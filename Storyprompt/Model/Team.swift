//
//  Team.swift
//  Storyprompt
//
//  Created by Utkarsh on 07/12/25.
//

import Foundation

struct Team {
    let id : TeamType
    let name : String // constant let and var can be changed
    let info : String
    let manager: Manager
    let founded: String
    var isPlaying: Bool = false
    
}
