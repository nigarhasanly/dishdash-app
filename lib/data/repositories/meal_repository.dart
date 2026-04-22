import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal_model.dart';

class MealRepository {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealCategory>> getCategories() async {
    final res = await http.get(Uri.parse('$_base/categories.php'));
    if (res.statusCode != 200) throw Exception('Failed to load categories');
    final List data = jsonDecode(res.body)['categories'];
    return data.map((e) => MealCategory.fromJson(e)).toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final res = await http.get(Uri.parse('$_base/filter.php?c=$category'));
    if (res.statusCode != 200) throw Exception('Failed to load meals');
    final List data = jsonDecode(res.body)['meals'] ?? [];
    return data.map((e) => Meal.fromJson(e)).toList();
  }

  Future<List<Meal>> searchMeals(String query) async {
    final res = await http.get(Uri.parse('$_base/search.php?s=$query'));
    if (res.statusCode != 200) throw Exception('Failed to search meals');
    final List data = jsonDecode(res.body)['meals'] ?? [];
    return data.map((e) => Meal.fromJson(e)).toList();
  }

  Future<Meal?> getRandomMeal() async {
    final res = await http.get(Uri.parse('$_base/random.php'));
    if (res.statusCode != 200) throw Exception('Failed to load random meal');
    final List data = jsonDecode(res.body)['meals'] ?? [];
    if (data.isEmpty) return null;
    return Meal.fromJson(data.first);
  }
}
