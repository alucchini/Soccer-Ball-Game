//
//  HomeView.swift
//  SoccerBallApp
//
//  Created by Antoine Lucchini on 23/05/2024.
//

import SwiftUI

struct HomeView: View {

    @State private var activeView: ActiveView = .home

    var body: some View {
        VStack {
            switch activeView {
            case .home:
                HStack {
                    Button {
                        activeView = .soccer
                    } label: {
                        VStack {
                            Image("soccer_ball")
                                .resizable()
                                .frame(width: 100, height: 100)
                            Text("Play")
                                .font(.title2)
                                .foregroundStyle(.black)
                        }
                    }
                }
                .padding(70)
            case .soccer:
                SoccerView()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white)
    }
}

#Preview {
    HomeView()
}
