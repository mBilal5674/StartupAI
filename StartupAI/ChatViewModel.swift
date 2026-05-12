//
//  ChatViewModel.swift
//  StartupAI
//
//  Created by Muhammad Bilal on 11/05/2026.
//

import Foundation
import SwiftUI
import Combine

class ChatViewModel: ObservableObject {
    
    @Published var messages: [Message] = []
    @Published var inputText: String = ""
    @Published var isLoading: Bool = false
    
    private let claudeService = ClaudeService()
    
    init() {
        messages.append(Message(
            role: "assistant",
            content: "👋 Hi! I'm your startup advisor. Share your business idea and I'll give you honest feedback — market opportunity, risks, and how to improve it. What's your idea?"
        ))
    }
    
    @MainActor
    func sendMessage() {
        let userText = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !userText.isEmpty, !isLoading else { return }
        
        messages.append(Message(role: "user", content: userText))
        inputText = ""
        isLoading = true
        
        messages.append(Message(role: "assistant", content: "", isStreaming: true))
        let aiIndex = messages.count - 1
        
        let history = messages
            .filter { !$0.isStreaming }
            .dropLast()
            .map { $0.toDict() }
        let apiMessages = Array(history) + [["role": "user", "content": userText]]
        
        claudeService.sendMessage(
            messages: apiMessages,
            onText: { [weak self] chunk in
                DispatchQueue.main.async {
                    self?.messages[aiIndex].content += chunk
                }
            },
            onComplete: { [weak self] in
                DispatchQueue.main.async {
                    self?.messages[aiIndex].isStreaming = false
                    self?.isLoading = false
                }
            },
            onError: { [weak self] error in
                DispatchQueue.main.async {
                    self?.messages[aiIndex].content = "Sorry, something went wrong. Please try again."
                    self?.messages[aiIndex].isStreaming = false
                    self?.isLoading = false
                }
            }
        )
    }
}
