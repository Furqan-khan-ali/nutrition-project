class NutritionResponse {
  final List<NutritionItem> items;

  NutritionResponse({required this.items});

  factory NutritionResponse.fromJson(Map<String, dynamic> json) {
    var list = json['items'] as List;
    List<NutritionItem> itemsList = list.map((i) => NutritionItem.fromJson(i)).toList();
    return NutritionResponse(items: itemsList);
  }
}

class NutritionItem {
  final String name;
  final double calories;
  final double servingSizeG;
  final double fatTotalG;
  final double fatSaturatedG;
  final double proteinG;
  final int sodiumMg;
  final int potassiumMg;
  final int cholesterolMg;
  final double carbohydratesTotalG;
  final double fiberG;
  final double sugarG;

  NutritionItem({
    required this.name,
    required this.calories,
    required this.servingSizeG,
    required this.fatTotalG,
    required this.fatSaturatedG,
    required this.proteinG,
    required this.sodiumMg,
    required this.potassiumMg,
    required this.cholesterolMg,
    required this.carbohydratesTotalG,
    required this.fiberG,
    required this.sugarG,
  });

  factory NutritionItem.fromJson(Map<String, dynamic> json) {
    return NutritionItem(
      name: json['name'] ?? 'Unknown',
      calories: (json['calories'] ?? 0).toDouble(),
      servingSizeG: (json['serving_size_g'] ?? 0).toDouble(),
      fatTotalG: (json['fat_total_g'] ?? 0).toDouble(),
      fatSaturatedG: (json['fat_saturated_g'] ?? 0).toDouble(),
      proteinG: (json['protein_g'] ?? 0).toDouble(),
      sodiumMg: json['sodium_mg'] ?? 0,
      potassiumMg: json['potassium_mg'] ?? 0,
      cholesterolMg: json['cholesterol_mg'] ?? 0,
      carbohydratesTotalG: (json['carbohydrates_total_g'] ?? 0).toDouble(),
      fiberG: (json['fiber_g'] ?? 0).toDouble(),
      sugarG: (json['sugar_g'] ?? 0).toDouble(),
    );
  }
}
