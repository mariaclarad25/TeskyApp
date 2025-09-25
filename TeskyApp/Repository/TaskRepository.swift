//
//  TaskRepository.swift
//  TeskyApp
//
//  Created by Maria Clara Dias on 24/09/25.
//

import Foundation

class TaskRepository {
    init(persistence: Persistence = UserDefaultsPersistence()) {
        self.persistence = persistence
        loadTasks()
    }
    
    var tasks: [Task] = []
    private let persistence: Persistence
    private let tasksKey = "tasky-app-tasks"
    
    private func saveTasks() {
        do {
            let tasksData = try JSONEncoder().encode(tasks)
            persistence.saveData(data: tasksData, key: tasksKey)
        } catch {
            print("Ocorreu um erro as salvar as tarefas: \(error)")
        }
    }
    
    private func loadTasks() {
        guard let tasksData = persistence.loadData(key: tasksKey) else { return }

        do {
            tasks = try JSONDecoder().decode([Task].self, from: tasksData)
        } catch {
            print("Ocorreu um erro as salvar as tarefas: \(error)")
        }
    }
    
    func addTask(newTask: Task) {
        tasks.append(newTask)
        saveTasks()
    }
    
    func removeTask(at index: Int) {
        guard index >= 0, index < tasks.count else { return }
        tasks.remove(at: index)
        saveTasks()
    }
    
    func completeTask(at index: Int) {
        guard index >= 0, index < tasks.count else { return }
        tasks[index].isCompleted.toggle()
        saveTasks()
    }
}
