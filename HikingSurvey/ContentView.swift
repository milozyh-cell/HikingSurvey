//
//  ContentView.swift
//  HikingSurvey
//
//  Created by yihua zhang on 3/14/26.
//

import SwiftUI

struct ContentView: View {
    @State var responses: [Response] = []
    @State private var responseText = ""
    
    var scorer = Scorer()
    
    var body: some View {
        VStack {
            
            Text("Opinions on Hiking")
                .frame(maxWidth: .infinity)
                .font(.title)
                .padding(.top, 24)
            
            ScrollView {
                ForEach(responses) { response in
                    ResponseView(response: response)
                }
            }
            
            TextField("What do you think about hiking?", text: $responseText)
                .textFieldStyle(.roundedBorder)
            
        }
        .onAppear {
            for response in Response.sampleResponses {
                saveResponse(text: response)
            }
        }
        .padding()
        .background(Color(white: 0.94))
    }
    
    func saveResponse(text: String) {
        let score = scorer.score(text)
        let response = Response(text: text, score: score)
        responses.insert(response, at: 0)
        
    }
    
}

#Preview {
    ContentView()
}
