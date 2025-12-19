//
//  ContentView.swift
//  Final project
//
//  Created by Student on 12/16/25.
//

import SwiftUI

struct Question {
        let text: String
        let answers: [String]
        let correctIndex: Int
    }



struct ContentView: View {
    @State private var playerHP = 100
    @State private var bossHP = 100
    @State private var currentQuestionIndex = 0
    @State private var questionsToPlay = 5
    @State private var showingBadGameOver = false
    @State private var showingGoodGameOver = false
    @State private var showCorrectAlert = false
    @State private var showWrongAlert = false
    @State private var showRealGame = false
    

    let numbOfQuestions = [5, 8]
        
    let questions: [Question] = [
        Question(text: "Originally given the Japanese title “Puckman,” what 1980s arcade game was inducted into the Guinness Book of Records as the 'Most Successful Coin-Operated Game'in 2005?", answers: ["Galiga","Pac-Man","Donkey-Kong"], correctIndex: 1),
        Question(text: "Which spooky 2001 GameCube game starring Mario’s brother got a reboot for Nintendo Switch in 2019?", answers: ["Dr.Luigi","Mario is Missing!","Luigi's Mansion"], correctIndex: 2),
        Question(text: "What is thought to be the first video game, created in 1958 and becoming popular in the 1970s?", answers: ["Spacewar","Pong","OXO"], correctIndex: 1),
        Question(text: "The company that created Fortnite, EPIC, also created a game engine that is licensed to other game creators, named what?", answers: ["Unreal","Unity","Torque"], correctIndex: 0),
        Question(text: "Pocket, Light, Color, and Advance were all styles or variants of what video game hardware system?", answers: ["Steam Deck","Game gear","Gameboy"], correctIndex: 2),
        Question(text: "What 2009 game, developed by Mojang, is an open sandbox in which players often build structures and battle creepers, zombies, and other 'mobs'?", answers: ["Cobalt","Cave game","Minecraft"], correctIndex: 2),
        Question(text: "What word—which shares its name with a popular soda brand—describes a 2D bitmap image, such as a video game character, that's integrated into a larger scene?", answers: ["Model","Sprite","Root"], correctIndex: 1),
        Question(text: "Although early versions of the game featured a character named 'Ivan the Space Biker,' the game's maker (Valve) eventually settled on 'Gordon Freeman' as the hero. What was the game?", answers: ["half-Life","Portal","Team Fortress 2"], correctIndex: 0),
        Question(text: "The third entry in an extremely popular post-apocalyptic video game franchise was set in an area known as 'Capital Wasteland,' which was the ruins of Washington, DC, and the surrounding countryside. What is the name of this franchise, which shares its title with the term for residual radioactive material in the atmosphere?", answers: ["Fallout","The Elder Scrolls","Doom"], correctIndex: 0),
        Question(text: "Sun, Moon, Diamond, Pearl, and SoulSilver have all been names of games in what iconic video game franchise?", answers: ["Legend of Zelda","Super Mario","Pokémon"], correctIndex: 2),
    ]
    


    var body: some View {
        
        let quizQuestion = questions[currentQuestionIndex]

        NavigationStack {
            VStack {
                Spacer()
                Text("☝️🤓 BOSS Battle 🔫😈")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.black)
                VStack(spacing: 15) {
                    Form {
                        if showRealGame == false {
                            Section {
                                Picker("Number of Questions", selection: $questionsToPlay) {
                                    ForEach(numbOfQuestions, id: \.self) {
                                        Text("\($0)")
                                    }
                                }
                                .pickerStyle(.segmented)
                            }
                            Button("Start Game") {
                                startGameFunc()
                            }
                        }
                        if showRealGame && playerHP > 0 && bossHP > 0 {
                            HStack {
                                Text("you:")
                                Text("\(playerHP) hp")
                                
                            }
                            HStack {
                                Text("Boss:")
                                Text("\(bossHP) hp")
                            }
                            
                            Text(quizQuestion.text)
                            
                            ForEach(0..<quizQuestion.answers.count,id: \.self)  {index in
                                Button(quizQuestion.answers[index]) {
                                    checkAnswer()
                                }
                            }
                            
                        }
                    }
                }
            }
        }
        .padding()
    }
    func startGameFunc() {
        playerHP = 100
        bossHP = 100
        currentQuestionIndex = 0
        showRealGame = true
    }
    func checkAnswer() {
        
    }
    
}

#Preview {
    ContentView()
}
