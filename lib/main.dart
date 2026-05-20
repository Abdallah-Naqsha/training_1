import 'package:flutter/material.dart';

void main() {
  runApp(Producer());
}

class Producer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProductPage());
  }
}

class ProductPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(title: Text('Fruits'), centerTitle: true),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // SizedBox(height: 15),
            ProductCard(name: 'apple', price: 40),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  const ProductCard({super.key, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),

      child: Container(
        width: 300,
        padding: EdgeInsets.all(30),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(Icons.apple, size: 100, color: Colors.blue),

            SizedBox(height: 15),
            Text(
              name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 15),
            Text(
              "\$$price",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Button(),
          ],
        ),
      ),
    );
  }
}

class Button extends StatefulWidget {
  @override
  State<Button> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<Button> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        setState(() {
          isFavorite = !isFavorite;
        });
      },

      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),

      label: Text(isFavorite ? 'Added to Favorite' : 'Add to Favorite'),

      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    );
  }
}
