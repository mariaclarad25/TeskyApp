//
//  TaskRepository.swift
//  TeskyApp
//
//  Created by Maria Clara Dias on 24/09/25.
//

import Foundation

class TaskRepository {
    init() {}
    
    var tasks: [Task] = []
    
    func addTask(newTask: Task) {
        tasks.append(newTask)
    }
    
    func removeTask(at index: Int) {
        guard index >= 0, index < tasks.count else { return }
        tasks.remove(at: index)
    }
    
    func completeTask(at index: Int) {
        guard index >= 0, index < tasks.count else { return }
        tasks[index].isCompleted.toggle()
    }
}
