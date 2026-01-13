import 'package:flutter_test/flutter_test.dart';
// Note: Ensure the import path matches your actual project name
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    test('should return a valid Weather model from Manila sample JSON', () {
      // 1. Arrange: Realistic Manila sample from OpenWeatherMap
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.02,
          "feels_like": 35.82,
          "temp_min": 30.06,
          "temp_max": 31.95,
          "pressure": 1011,
          "humidity": 62
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 80},
        "clouds": {"all": 75},
        "dt": 1705305600,
        "sys": {
          "type": 1,
          "id": 7905,
          "country": "PH",
          "sunrise": 1705271112,
          "sunset": 1705311925
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert
      expect(weather.city, equals('Manila'));
      expect(weather.temperature, equals(31.02));
      expect(weather.description, equals('broken clouds'));
      expect(weather.humidity, equals(62));
      expect(weather.windSpeed, equals(4.12));
    });

    test('should handle missing or null values gracefully using defaults', () {
      // Test cases for edge cases where optional fields might be missing
      final Map<String, dynamic> incompleteJson = {
        "main": {"temp": 25.0, "humidity": 80},
        "weather": [
          {"description": "sunny"}
        ],
        "wind": {"speed": 5.0},
        "name": "Quezon City"
      };

      final weather = Weather.fromJson(incompleteJson);

      expect(weather.city, equals('Quezon City'));
      expect(weather.temperature, equals(25.0));
      expect(weather.description, equals('sunny'));
      expect(weather.humidity, equals(80));
      expect(weather.windSpeed, equals(5.0));
    });
  });
}