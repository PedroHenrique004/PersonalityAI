//
//  ChatViewModel.swift
//  PersonalityAI
//
//  Created by Pedro Santos on 13/03/26.
//

import Foundation
import FoundationModels

@MainActor
@Observable
class ChatViewModel {
    var question: String = ""
    var answer: String = ""
    var isLoading: Bool = false
    var selectedPersonality: Personality = .calm
    var errorMessage: String? = nil
    
    func ask() async {
        guard !question.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        isLoading = true
        answer = ""
        errorMessage = nil
        
        do {
            let model = SystemLanguageModel.default
            
            guard case .available = model.availability else {
                errorMessage = "Modelo não disponível neste dispositivo."
                isLoading = false
                return
            }
            
            let session = LanguageModelSession(
                instructions: Instructions(selectedPersonality.systemPrompt)
            )
            
            let response = try await session.respond(to: question)
            answer = response.content
            
        } catch {
            errorMessage = "Erro: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
