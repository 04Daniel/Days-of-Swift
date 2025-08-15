//
//  Calculate.swift
//  Battle Nation Calculator
//
//  Created by Daniel Truong on 8/3/25.
//
import Foundation

struct Building: Identifiable {
    let id = UUID()
    var name: String
    var calculation: Float
    
    init (_ name: String, _ output: Int, _ timeLength: Int, _ timeMeasurement: String) {
        var calculation = Float(output) / Float(timeLength)
        
        if timeMeasurement == "Minutes" {
            calculation *= 60
        } else if timeMeasurement == "Days" {
            calculation /= 24
        }
        
        self.name = name
        self.calculation = calculation
    }
}

