import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_model..dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String address = '';

  void _checkout(BuildContext context, CartModel cart) {
    if (cart.count == 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cart is empty')));
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Checkout'),
        content: Form(
          key: _formKey,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: (v) => (v == null || v.isEmpty) ? 'Enter name' : null,
              onSaved: (v) => name = v ?? '',
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Address'),
              validator: (v) => (v == null || v.isEmpty) ? 'Enter address' : null,
              onSaved: (v) => address = v ?? '',
            ),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                // Simulate order placement
                Navigator.pop(context);
                cart.clear();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed!')));
                Navigator.pop(context); // go back to home
              }
            },
            child: const Text('Place Order'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context);
    final items = cart.items;
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart'), backgroundColor: Colors.red),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: items.isEmpty
            ? const Center(child: Text('Your cart is empty'))
            : Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final Product p = items[index];
                  return ListTile(
                    leading: Image.network(p.image, width: 50, height: 50, fit: BoxFit.cover, errorBuilder: (_, __, ___) {
                      return Container(width: 50, height: 50, color: Colors.white12);
                    }),
                    title: Text(p.name),
                    subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => cart.remove(p),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: Text('Total: \$${cart.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18))),
                ElevatedButton(
                  onPressed: () => _checkout(context, cart),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Checkout'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
