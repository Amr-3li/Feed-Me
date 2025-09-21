import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant/features/chief_part/add_new_item/data/models/food_details.dart';
import 'package:restaurant/features/chief_part/add_new_item/data/repository/meal_repository.dart';
import 'package:restaurant/features/chief_part/add_new_item/presentation/manager/food_cubit/food_state.dart';

class FoodCubit extends Cubit<FoodState> {
  final MealRepository _mealRepository;

  FoodCubit(this._mealRepository) : super(FoodInitial());

  Future<void> createMeal({required FoodDetails foodDetails}) async {
    emit(FoodLoading());
    try {
      await _mealRepository.createMeal(foodDetails: foodDetails);
      emit(FoodLoaded());
    } catch (e) {
      emit(FoodError(e.toString()));
    }
  }
}
