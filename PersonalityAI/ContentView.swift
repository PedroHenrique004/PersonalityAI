import SwiftUI

struct ContentView: View {
    @State private var vm = ChatViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.08, green: 0.08, blue: 0.10)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        // Header
                        VStack(spacing: 4) {
                            Text("Escolha a personalidade")
                                .font(.title3)
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                            Text("Como você quer que eu responda?")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.5))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                        .padding(.top, 8)
                        
                        // Seletor de personalidade
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(Personality.allCases) { personality in
                                    PersonalityButton(
                                        personality: personality,
                                        isSelected: vm.selectedPersonality == personality
                                    ) {
                                        vm.selectedPersonality = personality
                                        vm.answer = ""
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        // Campo de pergunta
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Sua pergunta")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundStyle(.white.opacity(0.6))
                                .padding(.horizontal)
                            
                            TextField("Ex: O que é amor?", text: $vm.question, axis: .vertical)
                                .lineLimit(3...6)
                                .padding(14)
                                .background(Color.white.opacity(0.07))
                                .foregroundStyle(.white)
                                .tint(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                )
                                .padding(.horizontal)
                        }
                        
                        // Botão de enviar
                        Button {
                            Task { await vm.ask() }
                        } label: {
                            HStack(spacing: 10) {
                                if vm.isLoading {
                                    ProgressView()
                                        .tint(.black)
                                        .scaleEffect(0.85)
                                }
                                Text(vm.isLoading ? "Pensando..." : "Perguntar \(vm.selectedPersonality.emoji)")
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.black)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(vm.isLoading ? Color.gray : Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .disabled(vm.isLoading || vm.question.isEmpty)
                        .padding(.horizontal)
                        
                        // Resposta
                        if !vm.answer.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 8) {
                                    Text(vm.selectedPersonality.emoji)
                                        .font(.title3)
                                    Text(vm.selectedPersonality.rawValue)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.white)
                                }
                                .padding(.horizontal)
                                
                                Text(vm.answer)
                                    .font(.body)
                                    .foregroundStyle(.white.opacity(0.85))
                                    .lineSpacing(5)
                                    .padding(16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color.white.opacity(0.07))
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                    )
                                    .padding(.horizontal)
                            }
                        }
                        
                        // Erro
                        if let error = vm.errorMessage {
                            Text(error)
                                .foregroundStyle(.red.opacity(0.8))
                                .font(.subheadline)
                                .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("PersonalityAI")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(Color(red: 0.08, green: 0.08, blue: 0.10), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}
