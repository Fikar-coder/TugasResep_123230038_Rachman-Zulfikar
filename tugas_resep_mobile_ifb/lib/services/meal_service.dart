import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class MealService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Ambil daftar resep berdasarkan kategori
  static Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/filter.php?c=$category'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'] as List?;
      if (meals == null) return [];
      return meals.map((m) => Meal.fromJson(m)).toList();
    }
    throw Exception('Gagal memuat resep');
  }

  /// Ambil detail resep berdasarkan ID
  static Future<Meal?> getMealById(String id) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/lookup.php?i=$id'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'] as List?;
      if (meals == null || meals.isEmpty) return null;
      return Meal.fromJson(meals[0]);
    }
    throw Exception('Gagal memuat detail resep');
  }
}
