//
//  ContentView.swift
//  Word Anagram Maker
//
//  Created by Matthew Patrick Stasiowski on 11/30/26.
//

import SwiftUI

struct ContentView: View {
    
    // word from user input
    @State private var inputWord = ""
    
    // switch real word anagrams vs all anagrams
    @State private var realWordsOnly = true
    
    // switch capitalized anagrams vs lowercased anagrams
    @State private var capitalLetters = true
    
    // switch alphabetical order vs reverse alphabetical sort order
    @State private var sortAZ = true
    
    var body: some View {
        NavigationStack {
            ZStack {
                // background gradient
                LinearGradient(colors: [.red, .orange, .yellow, .green, .blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .brightness(0.4)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // app title
                    Text("Word Anagram Maker")
                        .font(.system(size: 36, weight: .light, design: .serif))
                    
                    // input field linked to inputWord var
                    TextField("Enter a word...", text: $inputWord)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .padding(.horizontal)
                        .font(.title)
                    
                    // clear input button
                    Button("Clear Word") {
                        inputWord = ""
                    }
                    
                    // real words or all anagrams picker
                    Picker("Anagram Type", selection: $realWordsOnly) {
                        Text("Real Words Only").tag(true)
                        Text("All Anagrams").tag(false)
                    }
                    .pickerStyle(.tabs)
                    .font(.title2)
                    
                    // capital or lowercase letters picker
                    Picker("Anagram Case", selection: $capitalLetters) {
                        Text("Capital Letters").tag(true)
                        Text("Lowercase Letters").tag(false)
                    }
                    .pickerStyle(.tabs)
                    .font(.title2)
                    
                    // Sort A-Z or Z-A picker
                    Picker("Anagram Sort", selection: $sortAZ) {
                        Text("Sort A-Z").tag(true)
                        Text("Sort Z-A").tag(false)
                    }
                    .pickerStyle(.tabs)
                    .font(.title2)
                    
                    // link to anagram view output
                    NavigationLink(destination: AnagramView(inputWord: inputWord, realWordsOnly: realWordsOnly, capitalLetters: capitalLetters, sortAZ: sortAZ)) {
                        Text("Generate Anagrams")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(inputWord.isEmpty)
                    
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
