import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ClothingSizeOrderScreen(),
    );
  }
}

class ClothingItem {
  String name;
  String imageUrl;
  List<String> sizes;

  ClothingItem({required this.name, required this.imageUrl, required this.sizes});
}

class ClothingSizeOrderScreen extends StatelessWidget {
  ClothingSizeOrderScreen({super.key});

  final List<ClothingItem> items = [
    ClothingItem(
      name: "T-Shirt",
      imageUrl: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab",
      sizes: ["S", "M", "L", "XL"],
    ),
    ClothingItem(
      name: "Jeans",
      imageUrl: "https://cdn-icons-png.flaticon.com/512/5258/5258257.png",
      sizes: ["28", "30", "32", "34"],
    ),
    ClothingItem(
      name: "Jacket",
      imageUrl: "https://thumbs.dreamstime.com/b/jacket-vector-icon-isolated-white-background-outline-thin-line-website-design-mobile-app-development-illustration-189421200.jpg",
      sizes: ["S", "M", "L"],
    ),
    ClothingItem(
      name: "Dresses",
      imageUrl: "https://cdn-icons-png.flaticon.com/512/82/82119.png",
      sizes: ["6", "7", "8", "9"],
    ),
  ];

  void showOrderPopup(BuildContext context, String product, String size) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text("Product Order Confirmation"),
          content: Text("$product (Size $size) order is placed! ✅"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text("Clothing Size Selector"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final product = items[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          product.imageUrl,
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(product.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    children: product.sizes.map((size) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          showOrderPopup(context, product.name, size);
                        },
                        child: Text("Order $size"),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
