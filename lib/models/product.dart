class Product {
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String imageUrl;
  final bool isFavorite;
  final String description;

  const Product({
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.price,
    this.oldPrice,
    this.isFavorite = false,
  });
}

final List<Product> products = [
  const Product(
      name: "Shoes",
      category: "Footwear",
      description: "This is a description of the product 1",
      imageUrl: "assets/images/shoe.jpg",
      price: 69.0,
      oldPrice: 189.0
  ),
  const Product(
      name: "Laptop",
      category: "Electronics",
      description: "This is a description of the product 2",
      imageUrl: "assets/images/laptop.jpg",
      price: 69.0,
      oldPrice: 189.0
  ),
  const Product(
      name: "Jordan Shoes",
      category: "Footwear",
      description: "This is a description of the product 3",
      imageUrl: "assets/images/shoe2.jpg",
      price: 69.0,
      oldPrice: 189.0
  ),
  const Product(
      name: "Puma",
      category: "Footwear",
      description: "This is a description of the product 4",
      imageUrl: "assets/images/shoes2.jpg",
      price: 69.0,
      oldPrice: 189.0
  ),
];