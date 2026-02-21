// This file contains the providers for the products in the app.
// A provider is a globally accessible piece of data that can be read and listened to by widgets in the app. 
// It is a way to manage state and share data across the app
import 'package:flutter_riverpod_example/models/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// make a list of products
const List<Product> allProducts = [
  Product(id: '1', title: 'Groovy Shorts', price: 12, image: 'assets/products/shorts.png'),
  Product(id: '2', title: 'Karati Kit', price: 34, image: 'assets/products/karati.png'),
  Product(id: '3', title: 'Denim Jeans', price: 54, image: 'assets/products/jeans.png'),
  Product(id: '4', title: 'Red Backpack', price: 14, image: 'assets/products/backpack.png'),
  Product(id: '5', title: 'Drum & Sticks', price: 29, image: 'assets/products/drum.png'),
  Product(id: '6', title: 'Blue Suitcase', price: 44, image: 'assets/products/suitcase.png'),
  Product(id: '7', title: 'Roller Skates', price: 52, image: 'assets/products/skates.png'),
  Product(id: '8', title: 'Electric Guitar', price: 79, image: 'assets/products/guitar.png'),
];

// 3 kinds of providers
// 1. Read only (into stateless widgets)
// 2. read/write providers (into stateful widgets)
// 3. Future provider (for async data fetching)
// 4. Notifier provider (notify widgets on data changes to rebuild widget tree)

// read only provider to the home screen to get the list of products
final productsProvider = Provider((ref) { return allProducts;}); // "Here is some data, anyone can read it but no one can change it" 

// read only provider to the home screen to get the list of products with price less than 50
final reducedProductsProvider = Provider((ref) {
  return allProducts.where((product) => product.price < 50).toList();
});