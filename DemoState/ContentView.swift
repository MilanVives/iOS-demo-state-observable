//
//  ContentView.swift
//  DemoState
//
//  Created by Milan on 07/10/2025.
//

import SwiftUI

struct ContentView: View {
//als var number niet @State is dan increment number niet
    @State var number = 3
//    var number2 = MyNumber()
@State var number2 = MyNumber()
    
    var body: some View {
        VStack {
            //Text("Number: \(number)")
            //    .font(.title)
            Text ("Number: \(number2.number)")
            Button(action: {
                //number += 1
                number2.increment()
            }) {
                Text("Increment")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
