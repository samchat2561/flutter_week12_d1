import 'package:flutter/material.dart';
// import 'package:flutter_week13/counter.dart';
import 'package:flutter_week13/counter_model.dart';
import 'package:flutter_week13/provider_state.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context)=>CounterModel(),
    child: MyApp(),
  ));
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
