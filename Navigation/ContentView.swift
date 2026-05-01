//
//  ContentView.swift
//  Navigation
//
//  Created by Valentin Constantin on 01/05/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var path = [Int]()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                //more code to come
                Button("Arata sheet 1"){
                    path = [1]
                }
                Button("Arata sheet 2"){
                    path = [2]
                }
            }.navigationDestination(for: Int.self) { selection in
                Text("You selected NUMBER \(selection)")
                
                Button("Mai adanc cu unu!"){
                    //code
                    path.append(selection+1)
                }
                if !path.isEmpty {
                    HStack {
                        Button("INAPOI!") {
                            path.removeLast()
                        }
                        Button("ACASA!") {
                            path = []
                        }
                    }
                    
                }
                
                
                Text("Suntem in view-ul cu numarul \(selection)")
                List {
                    Section("Traseul tău (Stack History)") {
                        // Iiterația corectă: folosim indicii pentru a evita erorile de identificare
                        ForEach(0..<path.count, id: \.self) { index in
                            Text("Nivel \(index): Valoare \(path[index])")
                                .font(.caption)
                                
                                .foregroundColor(path[index] == selection ? .blue : .secondary)
                        }
                    }
                }
                .frame(height: 400) // Îi dăm o înălțime fixă ca să nu ocupe tot ecranul
            }
            
            
            
        }}
}

#Preview {
    ContentView()
}
