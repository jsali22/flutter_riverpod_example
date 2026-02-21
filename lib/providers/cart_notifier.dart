// Notifier is a state manager that can change state and notify "listeners" (widgets that are listening to the provider) to rebuild the widget tree on data changes.
// Notify the cart screen on data changes to rebuild the widget tree (add/remove products from the cart and update the total price)

import 'package:flutter_riverpod_example/models/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends Notifier<Set<Product>> {

  // build method in a notifier provider does not build a widget, it builds the actual data that the provider will manage/provide, in this case a set of products in the cart.
  @override
  Set<Product> build() {
    return {}; // initialize the cart with an empty set of products
  }

  void addProduct(Product product) {
    if (!state.contains(product)) {
      // ... is the "spread operator" that creates a new set with the previous products in the cart and the new product to be added.
      state = {...state, product}; // add the product to the cart and notify listeners to rebuild the widget tree (internal state variable is updated with a new set that contains the previous products and the new product)
    }
  }

  void removeProduct(Product product) {
    if (state.contains(product)) {
      // where method is like sql where clause that filters the products in the cart and returns a new set without the product to be removed.
      state = state.where((prod) => prod.id != product.id).toSet(); // remove the product from the cart and notify listeners to rebuild the widget tree
    }
  }

}

final cartNotifierProvider = NotifierProvider<CartNotifier, Set<Product>>(() => CartNotifier()); // create a notifier provider for the cart notifier and provide it to the app

// cartTotalProvider, dependent provider (depends on the cart notifier provider) to calculate the total price of the products in the cart and notify listeners to rebuild the widget tree on data changes
final cartTotalProvider = Provider((ref) {
  final cartProducts = ref.watch(cartNotifierProvider); // watch the cart notifier provider to get the cart products and rebuild the widget tree on data changes
  
  int total = 0;
  for (Product product in cartProducts) {
    total += product.price;
  }
  return total;
});