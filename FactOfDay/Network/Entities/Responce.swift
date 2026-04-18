import Foundation

//Responce
struct Responce: Decodable {
    let choices: [Choices]
}

struct Choices: Decodable {
    let message: Message
}

struct Message: Codable {
    let role: String
    let content: String
}

//Request

struct Request: Codable {
    var model: String = "gpt-5.4"
    let messages: [Message]
}
