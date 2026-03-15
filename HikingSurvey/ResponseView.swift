//
//  ResponseView.swift
//  HikingSurvey
//
//  Created by yihua zhang on 3/15/26.
//

import SwiftUI

struct ResponseView: View {
    var response: Response
    
    var body: some View {
        HStack() {
            Text(response.text)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Spacer()
            
            Image(systemName: response.sentiment.icon)
                .frame(width: 30, height: 30)
                .foregroundStyle(.white)
                .background(RoundedRectangle(cornerRadius: 8)
                    .fill(response.sentiment.sentimentColor)
                )
        }
        .padding(16)
        
        .background(RoundedRectangle(cornerRadius: 8)
            .fill(.white)
        )
    }
}
