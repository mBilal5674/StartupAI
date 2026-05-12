//
//  Message.swift
//  StartupAI
//
//  Created by Muhammad Bilal on 11/05/2026.
//

import Foundation

struct Message: Identifiable {
    let id = UUID()
    let role: String      // "user" or "assistant"
    var content: String   // the text
    var isStreaming: Bool = false  // true while AI is typing
    
    // Convert to format Anthropic API expects
    func toDict() -> [String: String] {
        return ["role": role, "content": content]
    }
}
