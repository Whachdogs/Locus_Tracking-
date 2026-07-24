import 'package:flutter/material.dart';

import 'setup.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Locus Cipher",
              style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            const Text("Where privacy begins."),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SetupScreen()),
                );
              },
              child: const Text("Start"),
            ),
          ],
        ),
      ),
    );
  }
}
