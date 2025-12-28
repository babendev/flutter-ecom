import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  final List<Product> products = const [
    Product(
      name: "Laptop",
      price: 9000,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQVLdQspGVrgi3sgWU90hj3TlE7w_1M6hIjA&s",
      description: "Laptop performant",
    ),
    Product(
      name: "Téléphone",
      price: 4000,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQVLdQspGVrgi3sgWU90hj3TlE7w_1M6hIjA&s",
      description: "Smartphone moderne",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Produits")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.network(product.image),
            title: Text(product.name),
            subtitle: Text("${product.price} DH"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
