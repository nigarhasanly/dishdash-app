import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repositories/meal_repository.dart';
import 'meal_event.dart';
import 'meal_state.dart';

class MealBloc extends Bloc<MealEvent, MealState> {
  final MealRepository _repo;

  MealBloc(this._repo) : super(MealInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<SelectCategory>(_onSelectCategory);
    on<SearchMeals>(_onSearchMeals);
  }

  Future<void> _onLoadHomeData(LoadHomeData event, Emitter emit) async {
  emit(MealLoading());
  try {
    final categories = await _repo.getCategories();
    final meals = await _repo.getMealsByCategory('Chicken');
    final featured = await _repo.getRandomMeal();

    emit(MealLoaded(
      categories: categories,
      meals: meals,
      featuredMeal: featured,
      selectedCategory: 'Chicken',
    ));
  } catch (e) {
    emit(MealError('Yemekler yüklenmedi: $e'));
  }
}

  Future<void> _onSelectCategory(SelectCategory event, Emitter emit) async {
    final current = state;
    if (current is! MealLoaded) return;

    emit(current.copyWith(selectedCategory: event.category));
    try {
      final meals = await _repo.getMealsByCategory(event.category);
      emit(current.copyWith(meals: meals, selectedCategory: event.category));
    } catch (_) {
      emit(MealError('Kategoriya yuklenmedi.'));
    }
  }

  Future<void> _onSearchMeals(SearchMeals event, Emitter emit) async {
    if (event.query.isEmpty) {
      add(LoadHomeData());
      return;
    }
    emit(MealLoading());
    try {
      final meals = await _repo.searchMeals(event.query);
      emit(MealLoaded(
        categories: const [],
        meals: meals,
        selectedCategory: '',
      ));
    } catch (_) {
      emit(MealError('Axtaris ugursuz oldu.'));
    }
  }
}
