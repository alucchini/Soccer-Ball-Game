//
//  SoccerScene.swift
//  SoccerBallApp
//
//  Created by Antoine Lucchini on 21/05/2024.
//

import SpriteKit
import GameplayKit
import UIKit

class SoccerScene: SKScene {
    private var ball: SKSpriteNode!

    private var scoreLabel: SKLabelNode!
    private var restartButton: SKLabelNode!
    private var personalBestLabel: SKLabelNode!

    private var score: Int = 0
    private let ballSize: CGFloat = 100.0 // Taille du ballon
    private var personalBest: Int {
        get {
            return UserDefaults.standard.integer(forKey: "personalBest")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "personalBest")
        }
    }

    // Ajouter un générateur de retour haptique
    private let feedbackGenerator = UIImpactFeedbackGenerator(style: .medium)

    override func didMove(to view: SKView) {
        // Configure la taille de la scène pour correspondre à la taille de la vue
        self.size = view.bounds.size

        backgroundColor = .white

        setupBall()
        setupScoreLabel()
        setupPersonalBestLabel()
        setupRestartButton()

        // Ajouter la gravité
        physicsWorld.gravity = CGVector(dx: 0, dy: -4.8)
    }

    private func setupBall() {
        let texture = SKTexture(imageNamed: "soccer_ball")
        ball = SKSpriteNode(texture: texture)
        ball.size = CGSize(width: ballSize, height: ballSize)
        ball.position = CGPoint(x: frame.midX, y: frame.midY)
        ball.physicsBody = SKPhysicsBody(circleOfRadius: ball.size.width / 2)
        ball.physicsBody?.restitution = 0.7
        ball.physicsBody?.linearDamping = 0.1
        ball.physicsBody?.allowsRotation = false
        ball.physicsBody?.velocity = .zero
        ball.physicsBody?.angularVelocity = 0
        addChild(ball)
    }

    private func setupScoreLabel() {
        scoreLabel = SKLabelNode(text: "Score: 0")
        scoreLabel.position = CGPoint(x: frame.midX, y: frame.maxY - 150)
        scoreLabel.fontSize = 24
        scoreLabel.fontColor = .black
        addChild(scoreLabel)
    }

    private func setupPersonalBestLabel() {
        personalBestLabel = SKLabelNode(text: "Personal Best: \(personalBest)")
        personalBestLabel.position = CGPoint(x: frame.midX, y: frame.maxY - 200)
        personalBestLabel.fontSize = 16
        personalBestLabel.fontColor = .black
        addChild(personalBestLabel)
    }

    private func setupRestartButton() {
        restartButton = SKLabelNode(text: "Restart")
        restartButton.position = CGPoint(x: frame.midX, y: frame.midY - 100)
        restartButton.fontSize = 24
        restartButton.fontColor = .blue
        restartButton.isHidden = true
        addChild(restartButton)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if let touch = touches.first {
            let location = touch.location(in: self)
            if restartButton.contains(location) && !restartButton.isHidden {
                restartGame()
            } else if ball != nil && ball.contains(location) {
                // Déclencher le retour haptique
                feedbackGenerator.impactOccurred()

                // Calculer la direction du rebond
                let offset = ball.position.x - location.x
                let impulseX = offset * 2
                let impulseY: CGFloat = 300

                ball.physicsBody?.applyImpulse(CGVector(dx: impulseX, dy: impulseY))

                // Incrémenter le score
                score += 1
                scoreLabel.text = "Score: \(score)"

                if score > personalBest {
                    personalBest = score
                    personalBestLabel.text = "Personal Best: \(personalBest)"
                }
            }
        }
    }

    override func update(_ currentTime: TimeInterval) {
        // Vérifier si le ballon est sorti de l'écran par le bas
        if ball != nil && ball.position.y + ball.size.height < frame.minY {
            gameOver()
        }

        // Empêcher le ballon de sortir par les côtés
        if ball != nil && ball.position.x < frame.minX {
            ball.position.x = frame.minX
            ball.physicsBody?.velocity.dx = -ball.physicsBody!.velocity.dx
        } else if ball != nil && ball.position.x > frame.maxX {
            ball.position.x = frame.maxX
            ball.physicsBody?.velocity.dx = -ball.physicsBody!.velocity.dx
        }
    }

    private func gameOver() {
        // Afficher un message de fin de jeu
        let gameOverLabel = SKLabelNode(text: "Game Over")
        gameOverLabel.position = CGPoint(x: frame.midX, y: frame.midY)
        gameOverLabel.fontSize = 48
        gameOverLabel.fontColor = .red
        addChild(gameOverLabel)

        // Afficher le bouton de redémarrage
        restartButton.isHidden = false

        // Arrêter le jeu
        isPaused = true

        // Supprimer le ballon
        ball.removeFromParent()
        ball = nil
    }

    private func restartGame() {
        // Réinitialiser le score
        score = 0
        scoreLabel.text = "Score: \(score)"

        // Réinitialiser la position du ballon
        setupBall()

        // Masquer le bouton de redémarrage
        restartButton.isHidden = true

        // Supprimer les labels de game over
        children.filter { $0 is SKLabelNode && ($0 as! SKLabelNode).text == "Game Over" }
            .forEach { $0.removeFromParent() }

        // Reprendre le jeu
        isPaused = false
    }
}
