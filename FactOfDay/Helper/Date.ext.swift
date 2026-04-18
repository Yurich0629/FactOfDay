//
//  Date.ext.swift
//  FactOfDay
//
//  Created by Илья Десятов on 18.04.2026.
//

import Foundation

extension Date {
    
    func dateToString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM"
        formatter.locale = .init(identifier: "RU_ru")
        return formatter.string(from: self)
    }
}
