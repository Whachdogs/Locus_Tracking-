import 'package:flutter/material.dart';

import 'map.dart';

class FamilyScreen extends StatelessWidget {
  final String userName;
  final String familyCode;

  const FamilyScreen({
    super.key,
    required this.userName,
    required this.familyCode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Family")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Family Code",

              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              familyCode,

              style: const TextStyle(
                fontSize: 32,
                letterSpacing: 5,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Members",

              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.person),

                title: Text(userName),

                subtitle: const Text("Administrator"),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (context) => const MapScreen()),
                  );
                },

                child: const Text("Open Map"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
