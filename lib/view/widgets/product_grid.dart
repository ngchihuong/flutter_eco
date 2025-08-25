import 'package:e_commerce_app_ui/models/product.dart';
import 'package:e_commerce_app_ui/view/widgets/product_card.dart';
import 'package:flutter/cupertino.dart';

class ProductGrid extends StatefulWidget {
  const ProductGrid({super.key});

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        var product = products[index];
        return GestureDetector(
          onTap: () {},
          child: ProductCard(product: product),
        );
      },
    );
  }
}
