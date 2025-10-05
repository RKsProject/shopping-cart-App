import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../models/cart_model..dart';
import 'product_detail.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Sample products (you can replace with API later)
  List<Product> sampleProducts() => [
    Product(
      id: '1',
      name: 'Comfy Sneakers',
      description: 'Stylish and comfortable sneakers for everyday wear.',
      price: 59.99,
      image: 'https://picsum.photos/200?image=10',
    ),
    Product(
      id: '2',
      name: 'Classic Watch',
      description: 'Elegant watch with leather strap.',
      price: 89.90,
      image: 'https://picsum.photos/200?image=20',
    ),
    Product(
      id: '3',
      name: 'Bluetooth Headphones',
      description: 'Noise-cancelling over-ear headphones.',
      price: 129.50,
      image: 'https://picsum.photos/200?image=30',
    ),
    Product(
      id: '4',
      name: 'Backpack',
      description: 'Durable backpack for travel and work.',
      price: 45.00,
      image: 'https://picsum.photos/200?image=40',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final products = sampleProducts();
    final cart = Provider.of<CartModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('QuickCart'),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.shopping_cart_outlined),
                if (cart.count > 0)
                  Positioned(
                    right: 0,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                      child: Text(
                        cart.count.toString(),
                        style: const TextStyle(fontSize: 10),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
              ],
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final p = products[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductDetail(product: p)),
                );
              },
              child: Card(
                color: Colors.grey[900],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(p.image, fit: BoxFit.cover, errorBuilder: (_, __, ___) {
                          return Container(
                            color: Colors.white12,
                            child: const Icon(Icons.image_not_supported, size: 40),
                          );
                        }),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text('\$${p.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 13)),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () => Provider.of<CartModel>(context, listen: false).add(p),
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                child: const Text('Add'),
                              ),
                              IconButton(
                                onPressed: () {
                                  // Quick preview: show name
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Preview: ${p.name}')),
                                  );
                                },
                                icon: const Icon(Icons.visibility),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
