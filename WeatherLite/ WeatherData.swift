//
//   WeatherData.swift
//  WeatherLite
//
//  Created by Pranjal yadav  on 10/09/25.
//

import Foundation

struct WeatherData: Codable {
    let name: String
    let main: Main
    let weather: [Weather]

    struct Main: Codable {
        let temp: Double
    }

    struct Weather: Codable {
        let description: String
        let icon: String
    }
}
