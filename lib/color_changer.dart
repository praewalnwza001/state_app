import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});
  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  late Color _currentColor;
  final List<Color> _currentColors = [Colors.red, Colors.green, Colors.yellow, Colors.purple];
  final Random _random = Random();

@override
  void initState() {
    super.initState();
    _currentColor = Colors.blue; // กำหนดสีเริ่มต้น
  }
  void _changeColor() {
    setState(() {
      _currentColor = _currentColors[_random.nextInt(_currentColors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        color: _currentColor,
        width: double.infinity,
        height: double.infinity,
        child: const Center(
          child: Text('Tap me'),
          ),
        ),
      );

  }
}