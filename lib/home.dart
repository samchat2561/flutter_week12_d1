import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          "State Management",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Text("Stateless Widget", style: TextStyle(fontSize: 30)),
      ),
    );
  }
}