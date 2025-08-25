//
//  PostViewModel.swift
//  TechTest25082025
//
//  Created by SGO-ARHAN on 25/08/25.
//

import Foundation
import Combine

class PostViewModel: ObservableObject {
    
    @Published var posts: [Post] = []
    @Published var errorMessage: String?
    
    private let webService = WebService()
    
    @MainActor
    func fetchPosts() async {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else {
            errorMessage = "Invalid URL"
            return
        }
        
        do {
            let fetchedPosts = try await webService.getPosts(url: url)
            self.posts = fetchedPosts
            self.errorMessage = nil
        } catch {
            self.posts = []
            if let error = error as? ErrorResults {
                switch error {
                case .serverError:
                    self.errorMessage = "A server error occurred."
                case .parsingError:
                    self.errorMessage = "Failed to parse the data."
                }
            } else {
                self.errorMessage = "An unexpected error occurred: \(error.localizedDescription)"
            }
        }
    }
}
