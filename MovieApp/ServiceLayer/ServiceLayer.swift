
//
//  NetworkService.swift
//  UnitTestApi
//
//  Created by shagar on 19/03/26.
//

import Foundation

protocol NetworkServiceProtocol {
    func fetch<T: Decodable>(endpoint: APIEndpoint) async throws -> T
}

class NetworkService: NetworkServiceProtocol {
    let session : URLSession
    init(session: URLSession = .shared) {
        self.session = session
    }
    func fetch<T: Decodable>(endpoint: APIEndpoint) async throws -> T {
        let (data,response) = try await session.data(from: endpoint.url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        guard (200...209).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(httpResponse.statusCode)
        }
        do {
           return try JSONDecoder().decode(T.self, from: data)
        }
        catch {
            throw NetworkError.decodingFailed
        }
    }
    
    
}

// MARK: - Custom errors
enum NetworkError: Error, Equatable, LocalizedError {
    case invalidResponse
    case httpError(Int)
    case decodingFailed
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidResponse:      return "Invalid server response."
        case .httpError(let code):  return "HTTP error: \(code)."
        case .decodingFailed:       return "Failed to decode response."
        case .unknown:              return "An unknown error occurred."
        }
    }
}


enum APIEndpoint {
    case users(page : Int)
    case user(id: Int)

    var url: URL {
        let base = "https://jsonplaceholder.typicode.com"
        switch self {
        case .users(let page):
            return URL(string: "\(base)/users?page=\(page)")!
        case .user(let id):
            return URL(string: "\(base)/users/\(id)")!
        }
    }
}
