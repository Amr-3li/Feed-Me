abstract class FoodState {}

class FoodInitial extends FoodState {}

class FoodLoading extends FoodState {}

class FoodLoaded extends FoodState {}

class FoodError extends FoodState {
  final String message;
  FoodError(this.message);
}
