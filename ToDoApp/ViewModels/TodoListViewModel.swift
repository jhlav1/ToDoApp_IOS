//
//  TodoListViewModel.swift
//  ToDoApp
//
//  Created by jhl on 2026-06-05.
//

import Foundation
import Combine

class TodoListViewModel: ObservableObject {
    @Published var todos: [TodoItem] = []

    func addTodo(title: String) {
        guard !title.isEmpty else { return }

        todos.append(
            TodoItem(title: title)
        )
    }
}
