

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import ' screens/home_screen.dart';
import 'providers/cart_provider.dart';
// import 'package:shopping_cart/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
