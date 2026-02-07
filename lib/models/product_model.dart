class Product {
  final String name;
  final double price;
  final String image;
  final double rating;
  int quantity;
  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    this.quantity = 1,
  });
}
