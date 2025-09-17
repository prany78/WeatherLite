
//
//  WeatherManager.swift
//  WeatherLite
//
//  Created by Pranjal yadav  on 10/09/25.
//

import Foundation

class WeatherManager: ObservableObject {
    @Published var weather: WeatherData?
    private let apiKey = "b362f345e9a605f64042b6a74d4cc2cf"

    func fetchWeather(for city: String) {
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Error fetching weather:", error.localizedDescription)
                return
            }

            guard let data = data else {
                print("No data returned")
                return
            }

            do {
                let decodedData = try JSONDecoder().decode(WeatherData.self, from: data)
                DispatchQueue.main.async {
                    self.weather = decodedData
                }
            } catch {
                print("Decoding error:", error.localizedDescription)
            }
        }.resume()
    }
}
