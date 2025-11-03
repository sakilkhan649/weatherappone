
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../Model/model.dart';

class WeatherService {
  static const String apiKey = '72e7e4f689134be0b3640336252309';
  static const String baseUrl = 'http://api.weatherapi.com/v1';

  Future<WeatherModel> getCurrentWeather(String location) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/current.json?key=$apiKey&q=$location'),
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<WeatherModel> getForecast(String location, int days) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/forecast.json?key=$apiKey&q=$location&days=$days'),
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load forecast data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<Location>> searchLocation(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/search.json?key=$apiKey&q=$query'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((loc) => Location.fromJson(loc)).toList();
      } else {
        throw Exception('Failed to search location');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}