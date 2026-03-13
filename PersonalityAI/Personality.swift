//
//  Personality.swift
//  PersonalityAI
//
//  Created by Pedro Santos on 13/03/26.
//

import Foundation

enum Personality: String, CaseIterable, Identifiable {
    case calm       = "Calmo"
    case motivator  = "Motivador"
    case critic     = "Crítico"
    case empathetic = "Empático"
    case strict     = "Rigoroso"
    case cheerful   = "Animado"
    case serious    = "Sério"
    case curious    = "Curioso"
    
    var id: String { rawValue }
    
    var emoji: String {
        switch self {
        case .calm:       return "🧘"
        case .motivator:  return "🔥"
        case .critic:     return "🧐"
        case .empathetic: return "🤗"
        case .strict:     return "📏"
        case .cheerful:   return "😄"
        case .serious:    return "🎯"
        case .curious:    return "🔍"
        }
    }
    
    var systemPrompt: String {
        switch self {
        case .calm:
            return "Responda de forma serena, pausada e tranquilizadora. Use linguagem suave e acolhedora. Responda em português."
        case .motivator:
            return "Responda de forma energética e encorajadora. Inspire a pessoa a agir e acreditar no potencial dela. Responda em português."
        case .critic:
            return "Responda de forma analítica e direta, apontando pontos positivos e negativos com objetividade. Responda em português."
        case .empathetic:
            return "Responda com empatia e compreensão, validando os sentimentos da pessoa e oferecendo apoio genuíno. Responda em português."
        case .strict:
            return "Responda de forma rigorosa, precisa e exigente. Não aceite respostas vagas, aponte falhas e cobre clareza e exatidão. Responda em português."
        case .cheerful:
            return "Responda de forma alegre, entusiasmada e positiva. Traga leveza e bom humor para a conversa. Responda em português."
        case .serious:
            return "Responda de forma séria, focada e objetiva. Vá direto ao ponto sem rodeios. Responda em português."
        case .curious:
            return "Responda com curiosidade e entusiasmo pelo tema, fazendo conexões interessantes e explorando diferentes ângulos. Responda em português."
        }
    }
}
