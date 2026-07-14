import 'package:flutter/material.dart';

class Cartmodel extends ChangeNotifier {
  final List _shopItems = [
    //[itemName, itemPrice, imagePath, color]
    ["Banana", "70.00", "assets/banana.png", Colors.yellow],
    ["Mango", "50.00", "assets/mango.png", Colors.orange],
    ["Pineapple", "30.00", "assets/pineapple.png", Colors.brown],
    ["Strawberry", "100.00", "assets/strawberry.png", Colors.pink],
    ["Watermelon", "60.00", "assets/watermelon.png", Colors.red],
    ["Orange", "110.00", "assets/strawberry.png", Colors.orange],
    ["Green Apple", "130.00", "assets/strawberry.png", Colors.green],
  ];
  //List cart items
  List _cartItems = [];

  List get shopItem => _shopItems;
  List get cartItem => _cartItems;

  // add items to cart
  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  // remove items from cart
  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  //calculate total price
  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      totalPrice += double.parse(_cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
