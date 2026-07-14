import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grocery_store/screen/homePage.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 80,
              right: 80,
              top: 140,
              bottom: 40,
            ),
            child: Image.asset('assets/grocery.png'),
          ),
          Padding(
            padding: const EdgeInsets.all(23),
            child: Text(
              "We deliver groceries at your doorstep",
              style: GoogleFonts.notoSerif(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 24),
          Text("Fresh Item Everyday", style: TextStyle(color: Colors.grey)),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return HomePage();
                },
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.purple,
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text("Get Started"),
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
