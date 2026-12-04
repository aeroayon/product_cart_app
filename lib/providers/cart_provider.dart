import 'package:flutter/material.dart';

import '../models/product.dart';
import '../data/product_data.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, int> _cartItems = {};

  String _searchQuery = '';
  String _selectedCategory = 'All';

  Map<int, int> get cartItems => _cartItems;

  String get searchQuery => _searchQuery;

  String get selectedCategory => _selectedCategory;

  List<Product> get allProducts => products;

  List<Product> get filteredProducts {
    return products.where((product) {
      final matchesSearch = product.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());

      final matchesCategory =
          _selectedCategory == 'All' ||
              product.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  int get totalItems {
    return _cartItems.values.fold(
      0,
          (total, quantity) => total + quantity,
    );
  }

  Product? getProduct(int id) {
    for (final product in products) {
      if (product.id == id) {
        return product;
      }
    }

    return null;
  }

  double get subtotal {
    double total = 0;

    for (final entry in _cartItems.entries) {
      final product = getProduct(entry.key);

      if (product != null) {
        total += product.price * entry.value;
      }
    }

    return total;
  }

  double get discount {
    return subtotal > 2000 ? subtotal * 0.10 : 0;
  }

  double get finalTotal {
    return subtotal - discount;
  }

  void addToCart(Product product) {
    _cartItems[product.id] =
        (_cartItems[product.id] ?? 0) + 1;

    notifyListeners();
  }

  void increaseQuantity(int id) {
    if (!_cartItems.containsKey(id)) return;

    _cartItems[id] = _cartItems[id]! + 1;

    notifyListeners();
  }

  void decreaseQuantity(int id) {
    if (!_cartItems.containsKey(id)) return;

    if (_cartItems[id]! > 1) {
      _cartItems[id] = _cartItems[id]! - 1;
    } else {
      _cartItems.remove(id);
    }

    notifyListeners();
  }

  void removeFromCart(int id) {
    _cartItems.remove(id);

    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();

    notifyListeners();
  }

  void updateSearch(String value) {
    _searchQuery = value;

    notifyListeners();
  }

  void updateCategory(String category) {
    _selectedCategory = category;

    notifyListeners();
  }
}