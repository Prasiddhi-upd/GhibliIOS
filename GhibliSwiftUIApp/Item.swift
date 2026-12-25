//
//  Item.swift
//  GhibliSwiftUIApp
//
//  Created by Prasiddhi Upadhyay on 12/25/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
