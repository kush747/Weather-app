import 'dart:convert';
import 'package:http/http.dart' as http;

class CityService {
  final String apiKey = '5caf0eccba1e063f1ae4e9360b5e3a27';

  Future<List<String>> fetchCitySuggestions(String query) async {
    if (query.isEmpty) return [];

    final url = Uri.parse(
      'https://api.openweathermap.org/geo/1.0/direct?q=$query&limit=5&appid=$apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((city) => city['name'] as String).toList();
    } else {
      throw Exception('Failed to load city names');
    }
  }
}
