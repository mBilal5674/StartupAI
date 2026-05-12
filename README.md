# StartupAI 🚀
An AI-powered startup advisor iOS app built with Claude API + SwiftUI.

Point it at your startup idea and get instant feedback on market opportunity, risks, and improvements — powered by Anthropic's Claude AI.

## Screenshots
## Screenshots
<img src="Screenshots/screenshot1.png" width="250"> 
<img src="Screenshots/screenshot2.png" width="250">
<img src="Screenshots/screenshot3.png" width="250">
<img src="Screenshots/screenshot4.png" width="250">

## Features
- 💬 Real-time streaming AI responses
- 🧠 Multi-turn conversation memory
- 🎯 Startup-focused AI advisor
- ⚡ Built entirely in SwiftUI
- 🔒 Secure API key handling

## Tech Stack
- Swift & SwiftUI
- Anthropic Claude API
- URLSession with streaming
- ObservableObject / Combine

## Requirements
- iOS 16+
- Xcode 14+
- Anthropic API key

## Setup
1. Clone the repo
```bash
   git clone https://github.com/mBilal5674/StartupAI.git
```
2. Create `Secrets.swift` in the StartupAI folder:
```swift
   enum Secrets {
       static let anthropicAPIKey = "YOUR_ANTHROPIC_API_KEY"
   }
```
3. Get your free API key at [console.anthropic.com](https://console.anthropic.com)
4. Open `StartupAI.xcodeproj` in Xcode
5. Run on your device or simulator

## How It Works
1. User types their startup idea
2. App sends it to Claude API with a startup advisor system prompt
3. Claude streams back analysis in real time
4. Response appears word by word just like ChatGPT

## Built By
Muhammad Bilal — Principal iOS Engineer
- [LinkedIn](https://www.linkedin.com/in/muhammad-bilal-165029b3/)
- [GitHub](https://github.com/mBilal5674)

## License
MIT