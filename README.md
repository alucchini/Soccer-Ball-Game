# ⚽ Soccer Ball App

A fun and interactive iOS game built with SwiftUI and SpriteKit. Tap the soccer ball to keep it in the air and beat your personal best score!

![iOS](https://img.shields.io/badge/iOS-17.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.0-orange.svg)
![Xcode](https://img.shields.io/badge/Xcode-15.4+-blue.svg)

## 📱 About

Soccer Ball App is a simple yet engaging physics-based game where players must tap the soccer ball to keep it airborne. The game features realistic physics, score tracking, and a personal best system that persists between sessions.

https://github.com/user-attachments/assets/02cb0822-7073-4d3c-8963-a599a3ac435b

## ✨ Features

- 🎮 **Physics-based gameplay** - Realistic ball physics with gravity and bounce mechanics
- 📊 **Score tracking** - Track your current score and personal best
- 💾 **Persistent storage** - Your personal best is saved using UserDefaults
- 📳 **Haptic feedback** - Tactile feedback when tapping the ball
- 🎯 **Simple controls** - Just tap the ball to keep it in the air
- 🔄 **Game restart** - Easy restart functionality when the game ends
- 🎨 **Clean UI** - Modern SwiftUI interface with SpriteKit integration

## 🛠️ Technologies

- **SwiftUI** - Modern declarative UI framework
- **SpriteKit** - 2D graphics and physics engine
- **UIKit** - Haptic feedback integration
- **UserDefaults** - Local data persistence

## 📋 Requirements

- iOS 17.0 or later
- Xcode 15.4 or later
- Swift 5.0
- iPhone device or simulator

## 🚀 Getting Started

### Prerequisites

Make sure you have Xcode installed on your Mac. You can download it from the [Mac App Store](https://apps.apple.com/us/app/xcode/id497799835) or from [Apple Developer](https://developer.apple.com/xcode/).

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/SoccerBallApp.git
cd SoccerBallApp
```

2. Open the project in Xcode:
```bash
open SoccerBallApp.xcodeproj
```

3. Select a simulator or connect your iPhone device

4. Build and run the project (⌘ + R)

## 📁 Project Structure

```
SoccerBallApp/
├── SoccerBallAppApp.swift      # App entry point
├── HomeView.swift               # Main navigation view
├── ViewEnum.swift               # View state management
└── Soccer/
    ├── SoccerView.swift         # SpriteKit scene wrapper (SwiftUI)
    └── SoccerScene.swift        # Core game logic and physics
```

## 🎮 How to Play

1. Launch the app and tap the **Play** button
2. Tap the soccer ball to apply an upward impulse
3. Keep the ball in the air by tapping it repeatedly
4. Try to beat your personal best score
5. If the ball falls off the bottom of the screen, the game ends
6. Tap **Restart** to play again

## 🏗️ Architecture

The app follows a clean architecture pattern:

- **SwiftUI Views** (`HomeView`, `SoccerView`) - Handle UI and navigation
- **SpriteKit Scene** (`SoccerScene`) - Manages game logic, physics, and rendering
- **State Management** - Uses `@State` for view state and UserDefaults for persistence

### Key Components

- **SoccerScene**: Main game scene that extends `SKScene`, handles physics, touch events, and game state
- **SpriteView**: SwiftUI wrapper that integrates the SpriteKit scene
- **Physics World**: Configured with custom gravity for realistic ball movement
- **Touch Handling**: Detects ball taps and applies directional impulses

## 🔧 Customization

You can easily customize the game by modifying these parameters in `SoccerScene.swift`:

- **Ball size**: Change `ballSize` constant
- **Gravity**: Modify `physicsWorld.gravity` in `didMove(to:)`
- **Ball physics**:
  - `restitution`: Controls bounce (0.0 = no bounce, 1.0 = full bounce)
  - `linearDamping`: Air resistance (higher = more resistance)
- **Impulse force**: Adjust `impulseX` and `impulseY` multipliers in `touchesBegan`

## 📸 Screenshots

_Add screenshots of your app here_

## 🤝 Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request.

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 👤 Author

**Antoine Lucchini**

- LinkedIn: [Your LinkedIn Profile]([https://linkedin.com/in/yourprofile](https://www.linkedin.com/in/antoine-lucchini-573178178/))

## 🙏 Acknowledgments

- Built with Apple's SpriteKit framework
- Inspired by classic arcade games

---

⭐ If you like this project, please give it a star!

