import 'package:flutter/material.dart';

/// A small reusable label used by the app's screens.
class HelloLabel extends StatelessWidget {
  final String text;
  final double fontSize;

  const HelloLabel({Key? key, required this.text, this.fontSize = 14}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: fontSize, color: Colors.black87),
      textAlign: TextAlign.center,
    );
  }
}
