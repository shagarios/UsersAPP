//
//  ContentView.swift
//  MovieApp
//
//  Created by shagar on 20/04/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
       Screen(viewModel: ViewModel(serviceLayer: NetworkService()))
    }
}

#Preview {
    ContentView()
}
