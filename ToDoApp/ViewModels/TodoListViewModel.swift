//
//  TodoListViewModel.swift
//  ToDoApp
//
//  Created by jhl on 2026-06-05.
//

import Foundation
import Combine
import SwiftUI

class TodoListViewModel: ObservableObject {
    @Published var todos: [TodoItem] = []

    func addTodo(title: String) {
        guard !title.isEmpty else { return }

        todos.append(
            TodoItem(title: title)
        )
    }
    
    func toggleTask(id: UUID) {

        if let index = todos.firstIndex(where: { $0.id == id }) {

            todos[index].isCompleted.toggle()
        }
    }
    
    func deleteTodo(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
    }
    
    
    
    
}
