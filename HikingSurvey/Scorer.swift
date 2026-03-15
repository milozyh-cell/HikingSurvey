//
//  Scorer.swift
//  HikingSurvey
//
//  Created by yihua zhang on 3/15/26.
//

import Foundation
import NaturalLanguage

class Scorer {
    let tagger = NLTagger(tagSchemes: [.sentimentScore])
    var sentimentScore = 0.0

    func score(_ text: String) -> Double {
        tagger.string = text
        tagger.enumerateTags(in: text.startIndex ..< text.endIndex,
                             unit: .paragraph,
                             scheme: .sentimentScore,
                             options: [])
        { sentimentTag, _ in
            if let sentimentString = sentimentTag?.rawValue,
               let score = Double(sentimentString) {
                sentimentScore = score
                return true
            }
            return false
        }
        return sentimentScore
    }
}
