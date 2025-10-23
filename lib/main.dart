import 'package:flutter/material.dart';

void main() {
  runApp(const ClothingListApp());
}

class ClothingListApp extends StatelessWidget {
  const ClothingListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clothing Size Selector',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Clothing Size Selector',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.pinkAccent.shade100,
          centerTitle: true,
        ),
        body: const ClothingListView(),
      ),
    );
  }
}

class ClothingListView extends StatelessWidget {
  const ClothingListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> clothingItems = [
      {'name': 'T-Shirt', 'price': '₹499', 'size': 'M'},
      {'name': 'Jeans', 'price': '₹999', 'size': 'L'},
      {'name': 'Jacket', 'price': '₹1499', 'size': 'XL'},
      {'name': 'Hoodie', 'price': '₹899', 'size': 'M'},
      {'name': 'Sweater', 'price': '₹799', 'size': 'S'},
     
    ];

    return ListView.builder(
      itemCount: clothingItems.length,
      itemBuilder: (context, index) {
        final item = clothingItems[index];
        final String firstLetter = item['name']!.substring(0, 1);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.pinkAccent.shade100,
              child: Text(
                firstLetter,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              item['name']!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            subtitle: Text(
              '${item['price']}, Size: ${item['size']}',
              style: const TextStyle(color: Colors.grey),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      title: const Text(
                        "Clothing Order Form",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      content: Text(
                          "${item['name']} (Size: ${item['size']}) has been selected!"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text("Select"),
            ),
          ),
        );
      },
    );
  }
}
