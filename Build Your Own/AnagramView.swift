//
//  AnagramView.swift
//  Build Your Own
//
//  Created by Matthew Patrick Stasiowski on 12/16/26.
//

import SwiftUI // imports SwiftUI

struct AnagramView: View { // main view
    
    let inputWord: String // stores a word inputed by the user
    
    @State private var anagrams: [String] = [] // array of generated anagrams
    
    var body: some View { // body
        NavigationStack // navigation stack
        {
            VStack(spacing: 20) { // vertical stack with spacing of 20 points
                Text("Resulting Anagrams") // output view title
                    .font(.largeTitle)
                    .bold()
                
                Text("Input Word:")
                    .font(.title2)
                Text(inputWord) // display word entered by user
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
                }
                
                List(anagrams, id: \.self) { // displays a list of anagrams
                    anagram in Text(anagram)
                }
                
                NavigationLink(destination: ContentView()) { // navigation link going back to input view
                    Text("Input New Word")
                }
            }
            .padding()
            .onAppear {
                generateAnagrams() // calls method to generate anagrams
            }
            
        }
    }
    
    func generateAnagrams() { // function to generate anagrams
        anagrams = [] // reset anagrams to empty
        
        for _ in 0..<1000 { // iterates from 0 to 1000, exclusively
            let anagram = String(inputWord.lowercased().shuffled()) // randomly shuffle the word inputed by user
            
            if anagram != inputWord.lowercased() && // checks if anagram is not original word
                !anagrams.contains(anagram) && // checks that the array doesn't already contain the anagram
                isRealWord(word: anagram) // check if anagram is a real word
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
}

#Preview {
    AnagramView(inputWord: "")
}
