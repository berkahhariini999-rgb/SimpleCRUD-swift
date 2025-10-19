//
//  ContentView.swift
//  SimpleCRUD
//
//  Created by Iqbal Alhadad on 19/10/25.
//

import SwiftUI
import SwiftData
struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var people: [PersonModel]
    @State private var newAgeString: String = ""
    @State private var person = PersonModel.PersonDetails()
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    Section(header: Text("New Person")) {
                        TextField("Name", text: $person.name)
                            .padding()
                            .background(Color(UIColor.tertiarySystemFill))
                            .cornerRadius(9)
                            .font(.system(size: 24, weight: .bold, design: .default))
                        
                        TextField("Age", text:$newAgeString)
                            .keyboardType(.numberPad)
                            .padding()
                            .background(Color(UIColor.tertiarySystemFill))
                            .cornerRadius(9)
                            .font(.system(size: 24, weight: .bold, design: .default))
                                
                            }
                    Section {
                        Button("Add Person"){
                            guard let age = Int(newAgeString) else {
                                return
                            }
                            let person = PersonModel(age: age, name: person.name)
                            modelContext.insert(person)
                            newAgeString = ""
                        }
                    
                    }
                    
                    List {
                        Section(header: Text("List of People")) {
                            ForEach(people) {
                                person in
                                NavigationLink(destination: EditView(person: person)) {
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(person.name)
                                                .font(.title)
                                            Text("Age: \(person.age)")
                                                .font(.subheadline)
                                                .foregroundStyle(Color.gray)
                                        }
                                        Spacer()
                                        Button(action:{
                                            if let index = people.firstIndex(of: person){
                                                modelContext.delete(people[index])
                                            }
                                        }) {
                                            Image(systemName: "trash")
                                                .foregroundColor(.red)
                                        }
                                    }
                                }
                                
                            }
                            .onDelete(perform: deleteTask)
                            
                        }
                    }
                    
                }
            }
        
        }
    }
    private func deleteTask(indexSet: IndexSet) {
        for index in indexSet {
            modelContext.delete(people[index])
        }
    }
}



#Preview {
    ContentView()
}
