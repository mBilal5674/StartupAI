//
//  ClaudeService.swift
//  StartupAI
//
//  Created by Muhammad Bilal on 11/05/2026.
//

import Foundation

class ClaudeService {
    
    private let apiKey = Bundle.main.infoDictionary?["ANTHROPIC_API_KEY"] as? String ?? ""
    private let apiURL = "https://api.anthropic.com/v1/messages"
    
    // This sends a message and streams back the response
    func sendMessage(
        messages: [[String: String]],
        onText: @escaping (String) -> Void,
        onComplete: @escaping () -> Void,
        onError: @escaping (String) -> Void
    ) {
        guard let url = URL(string: apiURL) else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        
        let body: [String: Any] = [
            "model": "claude-sonnet-4-6",
            "max_tokens": 1024,
            "stream": true,
            "system": """
                You are a startup idea validator and business coach. 
                When someone shares a startup idea, you analyze it covering:
                - Market opportunity
                - Key risks
                - 3 actionable improvements
                - Overall verdict (Go for it / Needs work / Pivot)
                Be direct, honest, and encouraging. Keep responses concise.
                """,
            "messages": messages
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        // Stream the response
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                onError(error.localizedDescription)
                return
            }
            
            guard let data = data,
                  let text = String(data: data, encoding: .utf8) else {
                onError("No data received")
                return
            }
            
            // Parse streaming response
            let lines = text.components(separatedBy: "\n")
            for line in lines {
                if line.hasPrefix("data: ") {
                    let jsonString = String(line.dropFirst(6))
                    if jsonString == "[DONE]" { continue }
                    
                    if let jsonData = jsonString.data(using: .utf8),
                       let json = try? JSONSerialization.jsonObject(with: jsonData) as? [String: Any],
                       let delta = json["delta"] as? [String: Any],
                       let textChunk = delta["text"] as? String {
                        onText(textChunk)
                    }
                }
            }
            onComplete()
        }
        task.resume()
    }
}
