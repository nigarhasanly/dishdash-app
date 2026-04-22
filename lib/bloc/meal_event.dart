abstract class MealEvent {}

class LoadHomeData extends MealEvent {}

class SelectCategory extends MealEvent {
  final String category;
  SelectCategory(this.category);
}

class SearchMeals extends MealEvent {
  final String query;
  SearchMeals(this.query);
}
