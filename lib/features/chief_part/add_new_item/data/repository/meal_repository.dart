import 'package:restaurant/features/chief_part/add_new_item/data/models/food_details.dart';

abstract class MealRepository {
  Future<void> createMeal({required FoodDetails foodDetails});
}
