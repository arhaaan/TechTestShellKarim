//
//  WebService.swift
//  TechTest25082025
//
//  Created by SGO-ARHAN on 25/08/25.
//

import Foundation

enum ErrorResults: Error {
    case serverError
    case parsingError
}

class WebService {
    func getPosts(url: URL) async throws -> [Post] {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw ErrorResults.serverError
            }
            
            do {
                let posts = try JSONDecoder().decode([Post].self, from: data)
                return posts
            } catch {
                throw ErrorResults.parsingError
            }
        }
}
