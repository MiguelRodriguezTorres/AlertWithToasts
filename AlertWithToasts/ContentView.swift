//
//  ContentView.swift
//  AlertWithToasts
//
//  Created by Miguel Rodriguez on 3/30/26.
//

import SwiftUI
import ToastUI

struct ContentView: View {
    @State private var showToast = false
    
    var body: some View {
        VStack {
            Spacer()
            Button {
                showToast = true
            } label: {
                Text("Show toast")
                    .bold()
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(5.0)
            }
            .padding()
        }
        .toast(isPresented: $showToast, dismissAfter: 1.0) {
            ToastView {
                Text("This is a toast 🍞!")
            }
        }
    }
}

#Preview {
    ContentView()
}
