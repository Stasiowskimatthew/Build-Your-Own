//
//  ContentView.swift
//  Build Your Own
//
//  Created by Matthew Patrick Stasiowski on 11/30/26.
//

import SwiftUI // Imports SwiftUI

struct ContentView: View { // Main view
    
    @State private var inputWord = "" // stores word entered by the user
    @State private var realWordsOnly = true // stores if only real word anagrams are displayed
    @State private var capitalLetters = true // stores if anagrams displayed are capitalized
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.red, .orange, .yellow, .green, .blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .brightness(0.4)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) { // vertical stack with 20 point spacing
                    
                    Text("Word Anagram Maker")  // app title
                        .font(.system(size: 36, weight: .light, design: .serif))
                    
                    TextField("Enter a word...", text: $inputWord) // field linked to inputWord variable
                        .textFieldStyle(.roundedBorder) // rounded border for field
                        .textInputAutocapitalization(.never) // disable automatic capitalization
                        .padding(.horizontal) // horizontal padding around the field
                        .font(.title)
                    
                    Button("Clear Word") {  // button to clear input
                        inputWord = ""
                    }
            
                        
                    Picker("Anagram Type", selection: $realWordsOnly) {
                        Text("Real Words Only").tag(true)
                        Text("All Anagrams").tag(false)
                    }
                    .pickerStyle(.tabs)
                    .font(.title2)
                    
                    Picker("Anagram Case", selection: $capitalLetters) {
                        Text("Capital Letters").tag(true)
                        Text("Lowercase Letters").tag(false)
                    }
                    .pickerStyle(.tabs)
                    .font(.title2)
                    
                    NavigationLink(destination: AnagramView(inputWord: inputWord, realWordsOnly: realWordsOnly, capitalLetters: capitalLetters)) {
                        Text("Generate Anagrams")  // button to anagram output view
                    }
                    .buttonStyle(.borderedProminent) // full button style
                    .disabled(inputWord.isEmpty) // disable button if input empty
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
