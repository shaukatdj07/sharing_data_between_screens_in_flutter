import 'package:flutter/material.dart';
import 'second_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController hcController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    hcController.dispose();
    super.dispose();
  }

  void _navigateToSecondScreen(String input) {
    if (input.isEmpty) {
      setState(() => _errorText = "Please enter your name");
    } else if (!RegExp(r'^[a-zA-Z]+$').hasMatch(input)) {
      setState(() => _errorText = "Name must contain only alphabets");
    } else {
      setState(() => _errorText = null);
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) => SecondScreen(name: input),
          transitionsBuilder: (_, anim, __, child) {
            return FadeTransition(opacity: anim, child: child);
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(" DJ ")),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image:AssetImage('undraw.co/mobile_login.png'),
            fit: BoxFit.cover ),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: "inputBox",
              child: TextField(
                controller: hcController,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: "Enter Your Name",
                  fillColor: const Color.fromARGB(255, 192, 241, 17),
                  prefixIcon: const Icon(Icons.person),
                  errorText: _errorText,
                ),
                onSubmitted: (value) => _navigateToSecondScreen(value.trim()),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
               icon: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.white),
                label: const Text(
                  "Go to Second Screen",
                   style: TextStyle(color: Colors.white), 
                    ),
                style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 89, 13, 220),
                foregroundColor: Colors.white, 
                shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
               ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                  onPressed: () => _navigateToSecondScreen(hcController.text.trim()),
            )
          ],
        ),
      ),
    );
  }
}
