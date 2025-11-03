import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService{
  final String apiKey = '5caf0eccba1e063f1ae4e9360b5e3a27';

  Future<Weather> fetchWeather(String city) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Weather.fromJson(data);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
//https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric
//5caf0eccba1e063f1ae4e9360b5e3a27