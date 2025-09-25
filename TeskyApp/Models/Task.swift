//
//  Task.swift
//  TeskyApp
//
//  Created by Maria Clara Dias on 24/09/25.
//

import Foundation

struct Task: Codable {
    var title: String
    var description: String?
    var isCompleted: Bool = false
}
