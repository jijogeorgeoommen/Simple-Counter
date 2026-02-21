//
//  ContentView.swift
//  Test
//
//  Created by jijo on 21/02/26.
//

import SwiftUI

struct ContentView: View {
    @State private var count = 0
    @State private var showAlertfor_negativevalue = false
    @State private var showAlertfor_counterReset = false
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing : 40) {
                HStack{
                    Spacer()
     // Code to Hide Reset Button when count is 0 and Show Reset if count is more than 0
                    if count > 0 {
                        Button {
                            showAlertfor_counterReset = true
                        } label: {
                            Text("Reset")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        .transition(.opacity.combined(with: .scale))
                    }
                }.animation(.spring(), value: count)
    // Title - Counter
                Text("Counter")
                    .font(.title)
                    .tracking(4)
                    .foregroundColor(.gray)
    // Field To show the count
                Text("\(count)").font(.system(size: 150, weight: .bold, design: .rounded)).foregroundColor(.white)
    // Buttons to increment and decrement count
                HStack (spacing: 10){
                    Button(action:{
                        if count > 0 {
                            count -= 1
                        } else {
                            showAlertfor_negativevalue = true
                        }
                    }){
                        Image(systemName: "minus")
                            .frame(width: 80, height: 80)
                            .background(.ultraThinMaterial)
                            .foregroundColor(.blue)
                            .clipShape(Circle())
                    }
                    
                    Button(action:{
                        count += 1
                    }){
                        Image(systemName: "plus")
                            .frame(width: 160, height: 80)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding()
        }
 // Alert  to show alert if user tap on "-" button when count is 0
        .alert("Can't go Negative", isPresented: $showAlertfor_negativevalue) {
            Button("Ok", role: .cancel){}
        }
// Alter to show when user tap on Reset button
        .alert("Reset Counter?", isPresented: $showAlertfor_counterReset) {
            Button("Reset", role: .destructive){
                count = 0
            }
            Button("Cancel", role: .cancel){}
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
