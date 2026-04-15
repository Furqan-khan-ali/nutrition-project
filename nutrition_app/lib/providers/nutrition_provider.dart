import 'package:flutter/foundation.dart';
import '../models/nutrition_model.dart';
import '../services/nutrition_service.dart';

class NutritionProvider with ChangeNotifier {
  List<NutritionItem> _items = [];
  bool _isLoading = false;
  String _error = '';

  List<NutritionItem> get items => _items;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchNutritionInfo(String query) async {
    if (query.trim().isEmpty) {
      _error = 'Please enter a food item to search';
      _items = [];
      notifyListeners();
      return;
    }
    
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _items = await NutritionService.getNutritionInfo(query);
      if (_items.isEmpty) {
        _error = 'No nutrition information found for "$query"';
      }
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _items = [];
      print('Error in fetchNutritionInfo: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearResults() {
    _items = [];
    _error = '';
    notifyListeners();
  }
}
