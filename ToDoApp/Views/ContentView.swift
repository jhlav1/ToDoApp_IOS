//
//  ContentView.swift
//  ToDoApp
//
//  Created by jhl on 2026-06-05.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = TodoListViewModel()
    @State private var newTodo = ""

    var body: some View {

        NavigationView {

            VStack {

                HStack {

                    TextField("New task", text: $newTodo)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") {
                        viewModel.addTodo(title: newTodo)
                        newTodo = ""
                    }
                }
                .padding()

                List(viewModel.todos) { todo in
                    //Text(todo.title)
                    HStack {

                            Button {

                                viewModel.toggleTask(id: todo.id)

                            } label: {

                                Image(
                                    systemName:
                                        todo.isCompleted
                                    ? "checkmark.circle.fill"
                                    : "circle"
                                )
                            }

                            Text(todo.title)
                                .strikethrough(todo.isCompleted)
                        }
                    
                }
            }
            .navigationTitle("ToDo App")
        }
    }
}

#Preview {
    ContentView()
}
