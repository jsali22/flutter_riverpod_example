import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_example/shared/cart_icon.dart';
import 'package:flutter_riverpod_example/providers/products_provider.dart';
import 'package:flutter_riverpod_example/providers/cart_notifier.dart';

// a ConsumerWidget uses a read only data provider to get the data and display it in the widget tree
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final allProducts = ref.watch(productsProvider); // watch the products provider to get the list of products (and rebuild the widget tree when the data changes)

    final cartProducts = ref.watch(cartNotifierProvider); // watch the cart notifier provider to get the cart products and rebuild the widget tree on data changes

    return Scaffold(
      appBar: AppBar(
        title: const Text('Garage Sale Products'),
        actions: const [CartIcon()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: allProducts.length,
          gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemBuilder:(context, index) {
            return Container(
              padding: const EdgeInsets.all(20),
              color: Colors.blueGrey.withAlpha(20),
              child: Column(
                children: [
                  Image.asset(allProducts[index].image, width: 60, height: 60), // display the product image
                  const SizedBox(height: 4),
                  Text(allProducts[index].title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), // display the product title
                  const SizedBox(height: 4),
                  Text('\$${allProducts[index].price}', style: const TextStyle(fontSize: 14, color: Colors.green)), // display the product price ($ sign is used to display the price in dollars)

                  if (cartProducts.contains(allProducts[index])) 
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          // remove the product from the cart and notify listeners to rebuild the widget tree
                          ref.read(cartNotifierProvider.notifier).removeProduct(allProducts[index]);
                        },
                        child: Text('Remove from Cart')),
                    ), 
             
                  if (!cartProducts.contains(allProducts[index]))
                    Expanded( 
                      child: TextButton(
                        onPressed: () {
                          // add the product to the cart and notify listeners to rebuild the widget tree
                          ref.read(cartNotifierProvider.notifier).addProduct(allProducts[index]);
                        },
                        child: const Text('Add to Cart')),
                    ),
  
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}