//
//  Manager.swift
//  Storyprompt
//
//  Created by Utkarsh on 07/12/25.
//

import Foundation


enum JobType{
    case manager
    case headCoach
}

struct Manager{
    let name:String
    let job: JobType
}
