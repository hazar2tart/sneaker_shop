import 'dart:core';

import 'package:flutter/material.dart';
import 'package:sneaker_shop/models/shoe.dart';

class Cart extends ChangeNotifier {
  //list of shoes
  List<Shoe> shoeShop = [
    Shoe(
        name: 'Nike Air',
        price: '150\$',
        imagepath: 'assets/images_shop/niki1.png',
        description: 'A stylish  sneaker .'),
    Shoe(
        name: 'Ultraboost',
        
        price: '180\$',
        imagepath: 'assets/images_shop/niki4.png',
        description: 'A premium running shoe .'),
    Shoe(
        name: 'Puma RS-X',
        price: '120\$',
        imagepath: 'assets/images_shop/niki2.png',
        description: 'A retro-inspired sneaker .'),
    Shoe(
        name: ' Balance ',
        price: '110\$',
        imagepath: 'assets/images_shop/niki3.png',
        description: 'A classic sneaker .'),
  ];

  //list of items in user cart
  List<Shoe> userCart = [];
  //get list of shoes
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  //get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  //add items to cart
  void addItemsToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  //remove item from cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
