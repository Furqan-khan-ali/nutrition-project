import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/nutrition_model.dart';

class NutritionService {
  static const String _baseUrl = 'https://api.calorieninjas.com/v1/nutrition';
  static const String _apiKey = 'Vj5oZevR8JnY7UI0XCAm6w==bicAgPz1T1IWaDoi';

  static Future<List<NutritionItem>> getNutritionInfo(String query) async {
    try {
      final encodedQuery = Uri.encodeComponent(query);
      final url = Uri.parse('$_baseUrl?query=$encodedQuery');

      print('Making request to: $url');

      final response = await http.get(
        url,
        headers: {
          'X-Api-Key': _apiKey,
          'Content-Type': 'application/json',
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['items'] == null || data['items'].isEmpty) {
          throw Exception('No nutrition data found for "$query"');
        }

        final nutritionResponse = NutritionResponse.fromJson(data);
        return nutritionResponse.items;
      } else {
        throw Exception(
            'Failed to load nutrition data (${response.statusCode}): ${response.body}');
      }
    } catch (e) {
      print('Error in getNutritionInfo: $e');
      rethrow;
    }
  }
}
