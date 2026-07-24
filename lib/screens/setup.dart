import 'dart:math';

import 'package:flutter/material.dart';

import 'family.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController codeController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    codeController.dispose();
    super.dispose();
  }

  String generateCode() {
    const chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    final random = Random();

    return List.generate(6, (_) => chars[random.nextInt(chars.length)]).join();
  }

  void createFamily() {
    if (nameController.text.trim().isEmpty) {
      showMessage("Enter your name.");
      return;
    }

    final String familyCode = generateCode();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FamilyScreen(userName: nameController.text, familyCode: familyCode),
      ),
    );
  }

  void joinFamily() {
    if (nameController.text.trim().isEmpty) {
      showMessage("Enter your name.");
      return;
    }

    if (codeController.text.trim().isEmpty) {
      showMessage("Enter the family code.");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FamilyScreen(
          userName: nameController.text,
          familyCode: codeController.text.toUpperCase(),
        ),
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Setup")),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const SizedBox(height: 20),

              const Text(
                "Create your profile",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text("Choose your name and create or join a family."),

              const SizedBox(height: 30),

              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Your name",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: createFamily,
                child: const Text("Create Family"),
              ),

              const SizedBox(height: 40),

              const Divider(),

              const SizedBox(height: 20),

              const Text(
                "Join an existing family",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: codeController,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: "Family Code",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: joinFamily,
                child: const Text("Join Family"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
