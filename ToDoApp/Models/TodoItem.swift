//
//  Untitled.swift
//  ToDoApp
//
//  Created by jhl on 2026-06-05.
//
import Foundation

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}

 

