import '../data/models/meal_model.dart';

abstract class MealState {}

class MealInitial extends MealState {}

class MealLoading extends MealState {}

class MealLoaded extends MealState {
  final List<MealCategory> categories;
  final List<Meal> meals;
  final Meal? featuredMeal;
  final String selectedCategory;

  MealLoaded({
    required this.categories,
    required this.meals,
    required this.selectedCategory,
    this.featuredMeal,
  });

  MealLoaded copyWith({
    List<MealCategory>? categories,
    List<Meal>? meals,
    Meal? featuredMeal,
    String? selectedCategory,
  }) {
    return MealLoaded(
      categories: categories ?? this.categories,
      meals: meals ?? this.meals,
      featuredMeal: featuredMeal ?? this.featuredMeal,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class MealError extends MealState {
  final String message;
  MealError(this.message);
}
