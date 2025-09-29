import 'package:flutter/material.dart';

void main() {
  runApp(const MyText());
}

class MyText extends StatelessWidget {
  const MyText({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            "Hai i am Text Widget",
            style: TextStyle(
              fontSize: 14.0,
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic),
            textAlign: TextAlign.center,
            )
          ),
      ),
    ); 
  }
}