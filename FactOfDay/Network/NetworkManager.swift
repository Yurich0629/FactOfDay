//
//  NetworkManager.swift
//  FactOfDay
//
//  Created by Илья Десятов on 18.04.2026.
//

import Foundation

final class NetworkManager {
    let urlString: String = "https://openai.bothub.chat/v1/chat/completions"
    
    func request(body: Request) async throws -> Responce {
        guard let url = URL(string: urlString) else { throw  URLError(.badURL)}
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("BearereyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImIyZjE1NWUzLWZ1ZTctNGU5OS04N2U2LTRmMTFmOTQxZjZiMiIsIm1zRGV2ZWxvcGVyIjp0cnV1LCJpYXQiOjE3NzU4MzQ3ODYsImV4cCI6MjA5MTQxMDc4NiwianRpIjoieEU4QWZDMVF0VDMtc3BWRSJ9.-L5gYhMPYvqVW0m5sx_LmqLBs1d38IA_eiURFXcxeAU", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, _) = try await URLSession.shared.data(for: request)
        
        return try JSONDecoder().decode(Responce.self, from: data)
    }
}
