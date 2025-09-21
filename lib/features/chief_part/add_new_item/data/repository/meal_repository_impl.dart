// ignore_for_file: depend_on_referenced_packages

import 'package:restaurant/core/network/api_helper.dart';
import 'package:restaurant/features/chief_part/add_new_item/data/models/food_details.dart';
import 'package:restaurant/features/chief_part/add_new_item/data/repository/meal_repository.dart';
import 'package:dio/dio.dart';

class MealRepositoryImpl implements MealRepository {
  final ApiHelper _apiHelper;

  MealRepositoryImpl(this._apiHelper);

  @override
  Future<void> createMeal({required FoodDetails foodDetails}) async {
    try {
      final data = foodDetails.toMap();
      await _apiHelper.postRequest(endPoint: '/meals', data: data);
    } on Exception catch (e) {
      print('Failed to create meal: $e');
      throw Exception('Failed to create meal');
    }
  }
}
