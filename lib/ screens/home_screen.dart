import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products = [
    Product(
      name: 'Samsung 65-Inch Neo QLED 4K Smart TV QA6...',
      price: 32899,
      image: 'assets/images/TV.png',
      rating: 4.5,
    ),
    Product(
      name: 'Apple 2025 MacBook Air 13-inch Laptop with....',
      price: 51000,
      image: 'assets/images/laptop.png',
      rating: 4.5,
    ),
    Product(
      name: 'POLAR Ignite 3 GPS Smartwatch iPhone ....',
      price: 19500,
      image: 'assets/images/watch.png',
      rating: 4.2,
    ),
    Product(
      name: 'Soundcore by Anker Life Q30 Hybrid Active Noise...',
      price: 2500,
      image: 'assets/images/headphone.png',
      rating: 4.2,
    ),
    Product(
      name: 'HONOR 400 5G Smartphone, 200MP AI ....',
      price: 3950,
      image: 'assets/images/phone.png',
      rating: 4.2,
    ),
    Product(
      name: 'JBL Go 4 Portable Bluetooth Speaker with I...',
      price: 3950,
      image: 'assets/images/JBL.png',
      rating: 4.2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        toolbarHeight: 80, //
        leadingWidth: 200, //
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Image.asset(
            'assets/images/logo.png',
            width: 200,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),

        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_cart, color: Colors.black),
                Positioned(
                  right: 0,
                  child: Consumer<CartProvider>(
                    builder: (context, cart, child) {
                      return CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.blue,
                        child: Text(
                          cart.cartItems.length.toString(),
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartScreen()),
              );
            },
          ),
        ],
      ),



      body: Column(
        children: [
          // Products Grid
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(12),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                var product = products[index];

                return Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Center(
                          child: Image.asset(product.image),
                        ),
                      ),
                      SizedBox(height: 6),

                      Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      Row(
                        children: [
                          Icon(Icons.star,
                              color: Colors.orange, size: 14),
                          SizedBox(width: 4),
                          Text(product.rating.toString()),
                        ],
                      ),

                      Spacer(),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${product.price} EGP',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.add_circle,
                                color: Colors.blue),
                            onPressed: () {
                              Provider.of<CartProvider>(
                                context,
                                listen: false,
                              ).addToCart(product);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),


          Container(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {

                    },
                    child: Text(
                      'Continue Shopping',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => CartScreen()),
                      );
                    },
                    child: Text(
                      'View Cart',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
