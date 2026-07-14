import 'package:flutter/material.dart';
import 'package:grocery_store/model/cartModel.dart';
import 'package:grocery_store/screen/introPage.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Cartmodel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
       home: const IntroPage()
       ),
    );
  }
}
