//
//  PersonModel.swift
//  SimpleCRUD
//
//  Created by Iqbal Alhadad on 19/10/25.
//

import Foundation
import SwiftData

@Model
class PersonModel {
    var age: Int
    var name: String
    
    init(age: Int?=0, name: String? = "") {
        self.age = age ?? 0
        self.name = name ?? ""
    }
}

extension PersonModel {
    struct PersonDetails: Codable {
        var age: Int? = 0
        var name: String = ""
    }
}


