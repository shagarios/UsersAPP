//
//  ViewModel.swift
//  MovieApp
//
//  Created by shagar on 20/04/26.
//

import Foundation
import Combine

class ViewModel : ObservableObject {
    @Published var userList : [User] = []
    @Published var isNextPage : Bool = false
    @Published var page : Int = 1
    let servieLayer : NetworkServiceProtocol
    init(serviceLayer: NetworkServiceProtocol) {
        self.servieLayer = serviceLayer
    }
    
    func fetchData() async {
        do {
            let response: [User] = try await servieLayer.fetch(endpoint: .users(page: self.page))
            self.userList = response
        }
        catch {
            
        }
    }
}
