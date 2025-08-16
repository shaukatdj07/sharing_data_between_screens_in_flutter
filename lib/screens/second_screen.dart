import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  final String name;
  const SecondScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(" DJ ")),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image:AssetImage('undraw.co/we.png'),
            fit: BoxFit.cover ),
        ),
        child: Center(
          child: Hero(
          tag: "inputBox",
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Text(
                "Welcome, $name 👋",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
