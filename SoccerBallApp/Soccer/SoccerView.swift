//
//  SoccerView.swift
//  SoccerBallApp
//
//  Created by Antoine Lucchini on 21/05/2024.
//

import SwiftUI
import SpriteKit

struct SoccerView: View {
    
    var scene: SKScene {
        let scene = SoccerScene()
        scene.size = CGSize(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        scene.scaleMode = .resizeFill
        return scene
    }

    var body: some View {
        SpriteView(scene: scene)
            .edgesIgnoringSafeArea(.all)
    }
}

struct SoccerView_Previews: PreviewProvider {
    static var previews: some View {
        PreviewWrapper()
    }

    struct PreviewWrapper: View {
        @State var activeView = ActiveView.soccer

        var body: some View {
            SoccerView()
        }
    }
}
