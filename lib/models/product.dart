// A simple product model class to represent products in the app. (Just structure of the data, no logic here)
class Product {
  const Product({ required this.id, required this.title, required this.price, required this.image });

  final String id;
  final String title;
  final int price;
  final String image;  // path to an image asset
}
