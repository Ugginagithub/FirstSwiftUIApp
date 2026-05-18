//
//  ContentView.swift
//  FirstSwiftUIApp
//
//  Created by Tarun on 15/05/26.
//

import SwiftUI

struct ContentView: View {
    
//    var body: some View {
//        
////MARK:    Learning Step1:
//        
////        VStack {
////            Image(systemName: "globe")
////                .imageScale(.large)
////                .foregroundStyle(.tint)
////            Text("Hello, world!")
////        }
////        .padding()
//        
//        //MARK: Learning Step2: adding navigationStack
////        NavigationStack{
////            Form{ // we can create the forms.
////                Text("Hello, world!")
////                
////                Section{ // sections to separate the texts.
////                    Text("Hello, world!")
////                    Text("Hello, world!")
////                    Text("Hello, world!")
////                }
////                
////            }
////            .navigationTitle("SwiftUI")
//////            .navigationBarTitleDisplayMode(.inline) //makes the navigation title center, use for specific times only.
////        }
//    }
    
    //MARK: Learning step 3: Modifying Program State
//    @State var tapCount = 0 // this is the main part once check. "@State"
//    var body: some View{
//        Button("Tap count is : \(tapCount)"){
//            tapCount += 1
//        }
//    }
    
    //MARK: Learning step 4: Binding the varibles with user interactions
//    @State var name = ""
//    var body: some View{
//        Form{
//            TextField("Enter your name", text: $name)
//            Text("Hello, \(name)")
//        }
//    }
    
    
    
    //MARK: Learning step 4: Creating view in loops.
//    let students = ["Tarun","varun","Karthik", "Datta"]
//    @State var selectedStudent = "Tarun"
//    var body: some View{
//        NavigationStack{
//            Form{
//                Picker("Selected Student:", selection: $selectedStudent){ //picker view contains a label, and selection drop down.
//                    ForEach(students, id: \.self){ //ForEach method always throws some data.Here "id" will identify the which element we are selecting.
//                        Text($0)
//                    }
//                }
//            }
//            .navigationTitle("Selecte a student")
//        }
//    }
    
    //MARK: we will make a spliting bill app.
    
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    
    let tipPercentages = [10,15,20,25,0]
    
    var body: some View{
        Form{
            Section{
                TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
                    .keyboardType(.decimalPad) // we can specify which keyboard need to open when tapped.
            }
            
            Section{
                Text(checkAmount,format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
            }
            .onAppear {
                print("View loaded")
                print("Initial amount: \(checkAmount)")
            }
        }
    }
}

#Preview {
    ContentView()
}
