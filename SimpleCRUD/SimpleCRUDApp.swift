//
//  SimpleCRUDApp.swift
//  SimpleCRUD
//
//  Created by Iqbal Alhadad on 19/10/25.
//

import SwiftUI
import SwiftData

@main
struct SimpleCRUDApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: PersonModel.self)
        }
    }
}
