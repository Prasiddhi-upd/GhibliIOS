//
//  GhibliSwiftUIAppApp.swift
//  GhibliSwiftUIApp
//
//  Created by Prasiddhi Upadhyay on 12/25/26.
//

import SwiftUI
import SwiftData

@main
struct GhibliSwiftUIAppApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
