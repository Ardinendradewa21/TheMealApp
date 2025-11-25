import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // 1. Ambil Kategori [cite: 104]
  Future<List<Category>> getCategories() async {
    final response = await http.get(Uri.parse('$_baseUrl/categories.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List items = data['categories']; // Key JSON-nya 'categories'
      return items.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Ambil List Makanan by Kategori [cite: 107]
  Future<List<MealSimple>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/filter.php?c=$category'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List items = data['meals']; // Key JSON-nya 'meals'
      return items.map((e) => MealSimple.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // 3. Ambil Detail Makanan by ID [cite: 125]
  Future<MealDetail> getMealDetail(String id) async {
    final response = await http.get(Uri.parse('$_baseUrl/lookup.php?i=$id'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List items = data['meals'];
      // API ini mengembalikan list, tapi isinya pasti cuma 1 item
      return MealDetail.fromJson(items[0]);
    } else {
      throw Exception('Failed to load meal detail');
    }
  }
}
