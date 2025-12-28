import 'package:flutter/material.dart';
import '../models/product.dart';
import 'confirmation_page.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(product.image, height: 150),
            const SizedBox(height: 10),
            Text(product.name, style: const TextStyle(fontSize: 22)),
            Text("${product.price} DH"),
            const SizedBox(height: 10),
            Text(product.description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ConfirmationPage()));
              },
              child: const Text("Commander"),
            ),
          ],
        ),
      ),
    );
  }
}
