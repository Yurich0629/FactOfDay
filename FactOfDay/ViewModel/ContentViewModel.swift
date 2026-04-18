//
//  ContentViewModel.swift
//  FactOfDay
//
//  Created by Илья Десятов on 18.04.2026.
//

import Foundation
import Combine

@MainActor
class ContentViewModel: ObservableObject {
    private let network = NetworkManager()
    @Published var isLoading: Bool = false
    @Published var text: String = "Нажми кнопку, чтобы узнать интересный факт, который произошел в этот день в истории."
    
    var messages: [Message] = [
        Message(role: "developer", content: "Ты - исторический ассистент. Назови один интересный и проверенный исторический факт, который произошнл в указанную дату в любой год. Требования - укажи год, факт должен быть реальным(не выдуманным) - кратко (1-2 предложения - без лишнего текста и объяснений и не повторяйся при каждом новом запросе - пиши на русском языке!")
    ]
    
    func generate() async {
        isLoading = true
        self.messages.append(Message(role: "user", content: Date.now.dateToString()))
        let req = Request(messages: messages)
        do {
            let responce = try await network.request(body: req)
            if let firstMessage = responce.choices.first {
                self.text = firstMessage.message.content
                self.messages.append(firstMessage.message)
            }
            isLoading = false
        } catch {
            text = error.localizedDescription
            isLoading = false
        }
    }
}
