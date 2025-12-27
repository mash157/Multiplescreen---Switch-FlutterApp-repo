import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'second_screen.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pink,
            foregroundColor: Colors.white,
            minimumSize: const Size(200, 60),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),

            elevation: 8,
          ), // closing parenthesis for styleFrom

          onPressed: () {
            Navigator.of(context).push(
              CupertinoPageRoute(builder: (context) => const SecondScreen()),
            );
          },
          child: const Text('Tap Me', style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
