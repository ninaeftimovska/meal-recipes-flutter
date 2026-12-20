
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // 1. Преземање на сите категории
  Future<List<Category>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['categories'] as List)
          .map((item) => Category.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Преземање на јадења од избрана категорија
  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/filter.php?c=${Uri.encodeComponent(category)}',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return [];
      }

      return (data['meals'] as List)
          .map((item) => Meal.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // 3. Пребарување на јадења во избрана категорија
  Future<List<Meal>> searchMeals(
    String query,
    String category,
  ) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/search.php?s=${Uri.encodeComponent(query)}',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return [];
      }

      final filteredMeals = (data['meals'] as List)
          .where(
            (item) =>
                item['strCategory']?.toString().toLowerCase() ==
                category.toLowerCase(),
          )
          .toList();

      return filteredMeals
          .map((item) => Meal.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  // 4. Преземање детален рецепт според ID
  Future<Meal> getMealDetails(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return Meal.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load recipe details');
    }
  }

  // 5. Преземање на случаен рецепт
  Future<Meal> getRandomMeal() async {
    final response = await http.get(
      Uri.parse('$baseUrl/random.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return Meal.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load random recipe');
    }
  }
}
