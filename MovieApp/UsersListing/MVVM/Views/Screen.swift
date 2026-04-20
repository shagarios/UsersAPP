//
//  Screen.swift
//  MovieApp
//
//  Created by shagar on 20/04/26.
//
import SwiftUI

struct Screen : View {
    @StateObject var viewModel : ViewModel
    init(viewModel: ViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(viewModel.userList,id: \.id) {item in
                    ItemView(user: item)
                        .onAppear {
                            if viewModel.userList.last?.id == item.id && viewModel.isNextPage{
                                viewModel.page += 1
                                Task {
                                   await viewModel.fetchData()
                                }
                            }
                        }
                }
            }
        }
        .task {
            await viewModel.fetchData()
        }
    }
    
}


