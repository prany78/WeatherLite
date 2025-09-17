
import SwiftUI

struct ContentView: View {
    @StateObject var weatherManager = WeatherManager()
    @State private var cityName = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                TextField("Enter City Name", text: $cityName)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)

                Button(action: {
                    weatherManager.fetchWeather(for: cityName)
                }) {
                    Text("Get Weather")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                if let weather = weatherManager.weather {
                    VStack(spacing: 10) {
                        Text(weather.name)
                            .font(.largeTitle)
                            .bold()

                        Text("\(Int(weather.main.temp))°C")
                            .font(.system(size: 50))
                            .bold()

                        Text(weather.weather.first?.description.capitalized ?? "")
                            .font(.title2)

                        if let icon = weather.weather.first?.icon {
                            AsyncImage(url: URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png")) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 100, height: 100)
                            } placeholder: {
                                ProgressView()
                            }
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(15)
                    .shadow(radius: 10)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Weather App")
            .background(Color(.systemGray6))
        }
    }
}
