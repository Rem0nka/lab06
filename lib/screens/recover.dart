import 'package:flutter/material.dart';

class RecoverScreen extends StatelessWidget {
  const RecoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recover Password")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [

              Image.asset(
                "assets/logo.png",
                height: 120,
              ),

              const SizedBox(height: 25),

              const TextField(
                decoration: InputDecoration(
                  labelText: "Enter login or email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) {
                      return const AlertDialog(
                        title: Text("Message"),
                        content: Text("Reset instructions sent"),
                      );
                    },
                  );
                },
                child: const Text("Reset password"),
              ),

              const SizedBox(height: 10),

              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Back to login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
