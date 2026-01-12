import 'package:flutter/material.dart';
import 'package:flutter_week13/counter_model.dart';
import 'package:provider/provider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>().count;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          "Provider State Counter",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Provider Counter",
              style: TextStyle(color: Colors.purple, fontSize: 30),
            ),
            Text("$counter", style: TextStyle(color: Colors.purple, fontSize: 200)),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterModel>().increment();
              debugPrint("${counter+ 1}");
            },
            child: Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterModel>().resetCounter();
              debugPrint("$counter");
            },
            child: Icon(Icons.restore),
          ),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterModel>().decrement();
              debugPrint("${counter - 1}");
            },
            child: Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
