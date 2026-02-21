import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_example/providers/cart_notifier.dart';
// import 'package:flutter_riverpod_example/providers/products_provider.dart';

// CartScreen uses a provider for stateful widegts to read/write data and notify widgets on data changes to rebuild the widget tree
class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool showCoupon = true;

  @override
  Widget build(BuildContext context) {

    // watch for changes in adding/removing products from the cart and rebuild the widget tree on data changes
    // "Listen to the provider and rebuild the widget tree when the data changes" (watch method is used to listen to the provider and rebuild the widget tree on data changes)
    final cartProducts = ref.watch(cartNotifierProvider); // watch the cart notifier provider to get the cart products and rebuild the widget tree on data changes
    final total = ref.watch(cartTotalProvider); // watch the cart total provider to get the total price of the products in the cart and rebuild the widget tree on data changes

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        centerTitle: true,
        // actions: [],
      ),
      body: Container(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Column(
              children: [
                // output cart products here
                for (var product in cartProducts)
                  Container(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    child: Row(
                      children: [
                        Image.asset(product.image, width: 60, height: 60),
                        const SizedBox(width: 10),
                        Text(product.title),
                        const Expanded(child: SizedBox(width: 10)),
                        Text('\$${product.price}'),
                      ],),
                  )
              ], // output cart products here
            ),

            // output totals here
            Text('Total price - \$$total'),
          ],
        ),
      ),
    );
  }
}