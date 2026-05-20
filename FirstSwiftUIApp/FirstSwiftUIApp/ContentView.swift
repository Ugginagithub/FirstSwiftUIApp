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
    
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = [10,15,20,25,0]
    
    //variable that calculates the total amount.
    var totalAmount : Double{
        //we declared the variables numberOfPeople,tipPercentage as @state, so these will change whenever the value or state of that variable is getting changed, automaticatially updates.
        
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        
        let tipvalue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipvalue
        let amountPerPerson = grandTotal / peopleCount
        return amountPerPerson
    }
    
    var body: some View{
        NavigationStack{
            Form{
                Section{
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
                        .keyboardType(.decimalPad) // we can specify which keyboard need to open when tapped.
                        .focused($amountIsFocused) // to hide the keyboard when amount is not focused.
                    
                    //now we will add a picker view.
                    Picker("Number of people:", selection: $numberOfPeople){
                        ForEach(2..<100){
                            Text("\($0) People")
                        }
                    }
                    //.pickerStyle(.navigationLink)// we can modify the picker view style, if we use this navgationLink, then we should be inside the navigationStack, so apply navigation stack.
                }
                
                Section("How much do you want to tip ?") { //way to give provide title to section.
                    Picker("Tip percentages:", selection: $tipPercentage){
                        ForEach(tipPercentages, id: \.self){
                            Text($0,format: .percent)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                //MARK: this section will give all the total with tip added.
                Section{
                    Text(totalAmount,format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
                }
                .onAppear {
                    print("View loaded")
                    print("Initial amount: \(checkAmount)")
                }
            }
            .navigationTitle("WeSpilt")
            .toolbar { // this adds a "done", button on the toolbar top right side of screen, when amount is entering
                if amountIsFocused{
                    Button("Done"){
                        amountIsFocused.toggle()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
