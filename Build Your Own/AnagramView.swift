//
//  AnagramView.swift
//  Word Anagram Maker
//
//  Created by Matthew Patrick Stasiowski on 12/16/26.
//

import SwiftUI

struct AnagramView: View {
    
    // word from user input
    let inputWord: String
    
    // switch real word anagrams vs all anagrams
    let realWordsOnly: Bool
    
    // switch capitalized anagrams vs lowercased anagrams
    let capitalLetters: Bool
    
    // switch alphabetical order vs reverse alphabetical sort order
    let sortAZ: Bool
    
    // stores cased version of input word
    @State private var casedInputWord = ""
    
    // array of generated anagrams
    @State private var anagrams: [String] = []
    
    var body: some View {
        NavigationStack
        {
            ZStack {
                // background gradient
                LinearGradient(colors: [.red, .orange, .yellow, .green, .blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .brightness(0.4)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // app title
                    Text("Word Anagram Maker")
                        .font(.system(size: 36, weight: .light, design: .serif))
                    
                    // display cased word entered by user
                    Text(casedInputWord)
                        .font(.title)
                        .bold()
                    
                    // check if any anagram found
                    if anagrams.isEmpty {
                        Text("No anagrams found.")
                            .foregroundStyle(.red)
                            .font(.title3)
                    } else {
                        Text("Found \(anagrams.count) anagram(s):")
                            .foregroundStyle(.green)
                            .font(.title3)
                            .bold()
                    }
                    
                    // display list of anagrams
                    List(anagrams, id: \.self) {
                        anagram in Text(anagram)
                    }
                    .scrollContentBackground(.hidden)
                    
                    // navigation link going back to input view
                    NavigationLink(destination: ContentView()) {
                        Text("Input New Word")
                    }
                }
                .padding()
                .onAppear {
                    // change case of input word based on user selection
                    changeInputWordCase()
                    // generate array of anagrams
                    generateAnagrams()
                }
            }
        }
    }
    
    // convert user word to capital or lowercase depend on user selection
    func changeInputWordCase() {
        if (capitalLetters == true) {
            casedInputWord = inputWord.uppercased()
        }
        else {
            casedInputWord = inputWord.lowercased()
        }
    }
    
    // generate anagrams by randomly shuffling user input 10000 times
    func generateAnagrams() {
        // reset anagrams to empty
        anagrams = []
        var anagram = ""
        var numShuffles = 0
        if (casedInputWord.count > 0) {
            numShuffles = factorial(casedInputWord.count) * 10
            if (numShuffles > 20000) {
                numShuffles = 20000
            }
        }
        // iterate from 0 to numPermutations
        for _ in 0..<numShuffles {
            // randomly shuffle the cased word inputed by user
            anagram = String(casedInputWord.shuffled())
            
            // if anagram is not the input word AND anagram not already in anagrams array
            // AND (anagram is a real word OR display all anagrams)
            if (anagram != casedInputWord && !anagrams.contains(anagram) &&
                (realWordsOnly == false || isRealWord(word: anagram)))
            {
                // append the anagram to the anagrams array
                anagrams.append(anagram)
            }
        }
        
        // sort the anagrams array A-Z or Z-A
        if (sortAZ == true) {
            anagrams.sort()
        } else {
            anagrams.sort(by: >)
        }
    }
    
    // check if word is a real word by using spell checker
    func isRealWord(word: String) -> Bool {
        // real word check requires a lowercased word because uppercased words generate false positive results
        let lowercaseWord = word.lowercased()
        return UITextChecker().rangeOfMisspelledWord(
            in: lowercaseWord,
            range: NSRange(location: 0, length: lowercaseWord.utf16.count),
            startingAt: 0,
            wrap: false,
            language: "en_US"
        ).location == NSNotFound
    }
    
    func factorial(_ n: Int) -> Int {
        var result = 1
        for i in 2...n {
            result *= i
        }
        return result
    }
}

#Preview {
    AnagramView(inputWord: "", realWordsOnly: true, capitalLetters: true, sortAZ: true)
}
