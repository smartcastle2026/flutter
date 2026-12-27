import 'package:flutter/material.dart';

class Lesson20261227 extends StatelessWidget {
  const Lesson20261227({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lesson 2026-12-27', style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromARGB(255, 26, 71, 150),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Type your user name:',
                prefixIcon: Icon(Icons.person),
                hintText: 'Enter your name here',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              decoration: InputDecoration(
                labelText: 'Type your email:',
                prefixIcon: Icon(Icons.email),
                hintText: 'Enter your email here',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
            ),
            SizedBox(height: 16.0),
            // ElevatedButton(),
          ],
        ),
      ),
    );
  }
}
