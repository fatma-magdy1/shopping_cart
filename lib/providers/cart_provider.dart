import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  List<Product> cartItems = [];

  void addToCart(Product product) {
    int index = cartItems.indexWhere((p) => p.name == product.name);

    if (index >= 0) {
      cartItems[index].quantity++;
    } else {
      cartItems.add(product);
    }
    notifyListeners();
  }

  void increaseQty(Product product) {
    product.quantity++;
    notifyListeners();
  }

  void decreaseQty(Product product) {
    if (product.quantity > 1) {
      product.quantity--;
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var item in cartItems) {
      total += item.price * item.quantity;
    }
    return total;
  }
}

