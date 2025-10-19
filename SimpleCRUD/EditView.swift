//
//  EditView.swift
//  SimpleCRUD
//
//  Created by Iqbal Alhadad on 19/10/25.
//

import Foundation
import SwiftUI
import SwiftData

struct EditView: View {
    
    @State var person: PersonModel
    @Environment(\.dismiss) var dismiss
    
    var ageString: String {
        String(person.age)
    }
    
    var ageBinding: Binding<String>{
        Binding<String>(
            get: { self.ageString},
            set: {self.person.age = Int($0) ?? 0})
        }

    
var body: some View {
    NavigationView {
        Form {
            Section(header: Text("Personal Information")){
                TextField("Name", text: $person.name)
                    .padding()
                    .background(Color(UIColor.tertiarySystemFill))
                    .cornerRadius(9)
                    .font(.system(size: 24, weight: .bold, design: .default))
            }
            Section (header: Text("Age")){
                TextField("Age", text: ageBinding)
                    .padding()
                    .background(Color(UIColor.tertiarySystemFill))
                    .cornerRadius(9)
                    .font(.system(size: 24, weight: .bold, design: .default))
            }
            Section {
                Button(action: {
                    person.name = person.name
                    person.age = Int(ageBinding.wrappedValue) ?? 0
                }) {
                    Text("Update Person")
                        .foregroundStyle(Color.white)
                        .font(.headline)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue)
                .cornerRadius(10)
            }
        }
        .navigationTitle("Edit Person")
      }
   }
}


