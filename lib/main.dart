import 'package:flutter/material.dart';
import 'package:flutter_week13/counter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); //1.constructor

  @override //2.build
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter State management",
        home: CounterScreen(),
    );
  }
}
