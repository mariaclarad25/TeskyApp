//
//  Task.swift
//  TeskyApp
//
//  Created by Maria Clara Dias on 24/09/25.
//

import Foundation

struct Task {
    var title: String
    var description: String?
    var isCompleted: Bool = false
}

var tasks: [Task] = [
    Task(title: "Trablahar"),
    Task(title: "Estudar Swift", description: "MVVM"),
    Task(title: "Fazer trabalho da faculdade")
]
