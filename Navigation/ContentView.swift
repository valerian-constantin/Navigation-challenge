//
//  ContentView.swift
//  Navigation
//
//  Created by Valentin Constantin on 01/05/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var path = NavigationPath()
    @State private var numarNiveleTrecute = [Int]()

    
    var body: some View {
        
        NavigationStack(path: $path) {
            VStack {
                //more code to come
                Button("Arata view"){
                    if path.isEmpty {
                    numarNiveleTrecute = []
                    }
                    
                    numarNiveleTrecute.append(1)
                    path.append(1)
                    
                    
                    
                }.frame(width: .infinity)
                
                    .padding(40)
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 23))
            }.navigationDestination(for: Int.self) { selection in
                
                
                
                Button("GO DEEPER!"){
                    //code
                    path.append(selection+1)
                    numarNiveleTrecute.append(selection)
                    
                }.buttonStyle(.borderedProminent).frame(width: 186, height: 150)
                if numarNiveleTrecute.count != -1 {
                    
                    Text("Active levels").font(.system(size: 26)).fontWeight(.bold)
                    ScrollView {
                        LazyVStack {
                            if numarNiveleTrecute.isEmpty {
                                Text("Level 1")
                            } else {
                                ForEach(0..<numarNiveleTrecute.count, id: \.self) { element in
                                    Text("Level \(element+1)")
                                        .foregroundStyle(element+1 == selection ? .blue : .secondary)
                                }
                            }
                            
                            
                            
                        }
                        
                        
                        
                    }
                    HStack {
                        
                        Button("ACASA!") {
                            path = NavigationPath()
                            numarNiveleTrecute = []
                        }.buttonStyle(.glassProminent)
                        
                    }.navigationBarBackButtonHidden(true)
                        .toolbar{
                            ToolbarItem(placement: .topBarLeading) {
                                Button {
                                    path.removeLast()
                                    numarNiveleTrecute.removeLast()
                                } label: {
                                    Label("Back", systemImage: "chevron.left")
                                }
                            }
                           
                        }
                    Text("suntem la nivelul \(selection)")
                    
                }
                
                
                Text("Suntem in view-ul cu numarul \(selection)")
                   
            }
            .navigationTitle("Navigation Test")
            
            
            
            
        }
    }
}

#Preview {
    ContentView()
}
