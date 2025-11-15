import 'package:flutter/material.dart';


class Product {
  final String name;
  final String imageUrl;
  final double price;

  Product({required this.name, required this.imageUrl, required this.price});
}


final List<Product> dummyProducts = [
  
  Product(name: "Laptop Modern", imageUrl: "assets/laptop.png", price: 12500000),
  Product(name: "Smartphone Premium", imageUrl: "assets/phone.png", price: 8999000),
  Product(name: "Headphone Bluetooth", imageUrl: "assets/headphone.png", price: 750000),
  Product(name: "Smartwatch Sporty", imageUrl: "assets/watch.png", price: 1800000),
  Product(name: "Keyboard Mekanik", imageUrl: "assets/keyboard.png", price: 950000),
  Product(name: "Mouse Nirkabel", imageUrl: "assets/mouse.png", price: 400000),
  Product(name: "Monitor 27 Inch", imageUrl: "assets/monitor.png", price: 3200000),
  Product(name: "Speaker Stereo", imageUrl: "assets/speaker.png", price: 550000),
];

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Desain Grid Produk',
      home: ProductGridScreen(),
    );
  }
}


class ProductGridItem extends StatelessWidget {
  final Product product;

  const ProductGridItem({super.key, required this.product});

 
  String _formatPrice(double price) {
    
    return 'Rp ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  @override
  Widget build(BuildContext context) {
   
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Anda men-tap produk: ${product.name}'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      
      child: Card(
        elevation: 6, 
        shadowColor: Colors.grey.shade500,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
          
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: product.imageUrl.startsWith("assets/") 
                    ? Image.asset(product.imageUrl, fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) {
                      
                      return const Icon(Icons.shopping_bag, size: 60, color: Colors.blueAccent);
                    })
                    : const Icon(Icons.shopping_bag, size: 60, color: Colors.blueAccent),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  
                  Text(
                    _formatPrice(product.price),
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Colors.deepOrange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Katalog Produk Grid", 
          style: TextStyle(color: Colors.white)
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      
      body: GridView.builder(
        padding: const EdgeInsets.all(12.0), 
        itemCount: dummyProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          
          crossAxisCount: 2, 
          
          crossAxisSpacing: 12.0, 
          mainAxisSpacing: 12.0, 
          
          childAspectRatio: 0.75, 
        ),
        itemBuilder: (context, index) {
          final product = dummyProducts[index];
          return ProductGridItem(product: product);
        },
      ),
    );
  }
}