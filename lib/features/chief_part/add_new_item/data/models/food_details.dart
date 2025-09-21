import 'package:flutter/widgets.dart';
import 'package:restaurant/features/chief_part/add_new_item/data/models/item_image.dart';

class FoodDetails {
  final String name;
  final List<String>? images;
  final int categoryId;
  final String description;
  final bool isAvailable;
  final List<Ingredient> ingredients;
  final List<SizeModel> sizes; // Made this a constant value

  const FoodDetails({
    required this.name,
    this.images,
    required this.categoryId,
    required this.description,
    required this.isAvailable,
    required this.ingredients,
    required this.sizes, // Constant size value
  });

  factory FoodDetails.fromMap(Map<String, dynamic> map) {
    return FoodDetails(
      name: map['name'] ?? '',
      images: map['images'] ?? [],
      categoryId: map['category_id']?.toInt() ?? 0,
      description: map['description'] ?? '',
      isAvailable: map['is_available'] == 1,
      ingredients: [],
      sizes: [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'images': images,
      'category_id': categoryId,
      'description': description,
      'is_available': isAvailable ? 1 : 0,
      'ingredients': ingredients.map((e) => e.id).toList(),
      'size': sizes
          .map(
            (sizeModel) => {'size': sizeModel.size, 'price': sizeModel.price},
          )
          .toList(),
    };
  }

  Map<String, dynamic> _addIngrediantAndSizesToJson(
    Map<String, dynamic> json,
    List<Ingredient> ingrediant,
    List<SizeModel> size,
  ) {
    for (var i = 0; i < ingrediant.length; i++) {
      json.addEntries({'ingredients[$i]': ingrediant[i].id}.entries);
    }
    for (var i = 0; i < size.length; i++) {
      json.addEntries({'sizes[$i][size]': size[i].size}.entries);
      json.addEntries({'sizes[$i][price]': size[i].price}.entries);
    }
    return json;
  }
}

class Ingredient {
  final int id;

  Ingredient({required this.id});
}

class SizeModel {
  final String size;
  final String price;

  SizeModel({required this.size, required this.price});
}
