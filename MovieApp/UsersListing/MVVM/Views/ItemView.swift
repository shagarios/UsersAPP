//
//  ItemView.swift
//  MovieApp
//
//  Created by shagar on 20/04/26.
//

import SwiftUI

struct ItemView : View {
    var user : User
    var body: some View {
        VStack{
            labelView(name: "name", value: user.name)
            labelView(name: "email", value: user.email)
            labelView(name: "phone", value: user.phone)
            labelView(name: "address", value: user.website)
        }
    }
    
    func labelView(name : String,value : String) -> some View {
        HStack {
            Text(name)
            Spacer()
            Text(value)
        }
    }
}
