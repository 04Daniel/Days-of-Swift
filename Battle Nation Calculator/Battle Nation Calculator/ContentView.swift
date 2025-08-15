//
//  ContentView.swift
//  Battle Nation Calculator
//
//  Created by Daniel Truong on 7/30/25.
//

import SwiftUI

struct ContentView: View {
    @State private var name = ""
    @State private var output = 0
    @State private var timeLength = 0
    @State private var timeMeasurement = "Minutes"
    @State private var times = ["Minutes", "Hours", "Days"]
    @State private var buildings = Array<Building>()

    var body: some View {
        NavigationStack {
            Form {
                Section("Shop Calculator") {
                    TextField("Name", text: $name)
                    
                    TextField("Shop Output", value:$output, format:.number)
                        .keyboardType(.numberPad)
                    
                    TextField("Length of Time", value:$timeLength, format:.number)
                        .keyboardType(.numberPad)
                    
                    Picker("Unit of Time", selection: $timeMeasurement) {
                        ForEach(times, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Button("Calculate") {
                    buildings.append(Building(name, output, timeLength, timeMeasurement))
                }
                
                Section ("Shop Outputs (per Hour)"){
                    ForEach(buildings) { building in
                        let calc = building.calculation
                        Text("\(building.name): \(String(format: "%.2f",calc)) per Hour")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
