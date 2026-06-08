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
                    Text(todo.title)
                }
            }
            .navigationTitle("ToDo App")
        }
    }
}

#Preview {
    ContentView()
}
