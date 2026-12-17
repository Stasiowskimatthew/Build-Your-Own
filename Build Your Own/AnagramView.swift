//
//  AnagramView.swift
//  Build Your Own
//
//  Created by Matthew Patrick Stasiowski on 12/16/26.
//

import SwiftUI // imports SwiftUI

struct AnagramView: View { // main view
    
    let inputWord: String // stores a word inputed by the user
    let realWordsOnly: Bool // stores if only real word anagrams are displayed
    let capitalLetters: Bool // stores if anagrams displayed are capitalized
    
    @State private var casedInputWord = "" // stores cased version of input word
    
    @State private var anagrams: [String] = [] // array of generated anagrams
    
    var body: some View { // body
        NavigationStack // navigation stack
        {
            ZStack {
                LinearGradient(colors: [.red, .orange, .yellow, .green, .blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .brightness(0.4)
                    .ignoresSafeArea()
                VStack(spacing: 20) { // vertical stack with spacing of 20 points
                    Text("Word Anagram Maker")  // app title
                        .font(.system(size: 36, weight: .light, design: .serif))
                    
                    Text(casedInputWord) // display word entered by user
                        .font(.title)
                        .bold()
                    
                    if anagrams.isEmpty { // checks if any anagram is found
                        Text("No anagrams found.")
                            .foregroundStyle(.red)
                            .font(.title3)
                    } else {
                        Text("Found anagrams:")
                            .foregroundStyle(.green)
                            .font(.title3)
                            .bold()
                    }
                    
                    List(anagrams, id: \.self) { // displays a list of anagrams
                        anagram in Text(anagram)
                    }
                    .scrollContentBackground(.hidden)
                    
                    NavigationLink(destination: ContentView()) { // navigation link going back to input view
                        Text("Input New Word")
                    }
                }
                .padding()
                .onAppear {
                    changeInputWordCase()
                    generateAnagrams() // calls method to generate anagrams
                }
            }
            
        }
    }
    
    func generateAnagrams() { // function to generate anagrams
        anagrams = [] // reset anagrams to empty
        
        for _ in 0..<10000 { // iterates from 0 to 10000, exclusively
            var anagram = String(casedInputWord.shuffled()) // randomly shuffle the word inputed by user
            
            if (anagram != inputWord && !anagrams.contains(anagram) &&
                (realWordsOnly == false || isRealWord(word: anagram)))
            {
                anagrams.append(anagram) // append the anagram to the array
            }
        }
        
        anagrams.sort() // sort the anagrams array
    }
    
    func isRealWord(word: String) -> Bool {
        return UITextChecker().rangeOfMisspelledWord(
            in: word,
            range: NSRange(location: 0, length: word.utf16.count),
            startingAt: 0,
            wrap: false,
            language: "en_US"
        ).location == NSNotFound
    }
    
    func changeInputWordCase() {
        if (capitalLetters == true) {
            casedInputWord = inputWord.uppercased()
        }
        else {
            casedInputWord = inputWord.lowercased()
        }
    }
}

#Preview {
    AnagramView(inputWord: "", realWordsOnly: true, capitalLetters: true)
}
