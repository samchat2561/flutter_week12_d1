import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0; //สถานะ (State) ภายใน widget
  final String _text = "เริ่มต้นโปรแกรม";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    debugPrint(_text);
  }

  @override
  void didChangeDependencies(){
    debugPrint('didChangeDependencies');
    super.didChangeDependencies();
  }

  void didPose(){
    debugPrint('dispose: Cleaning up resource');
    super.dispose();
  }

  void _incrementCounter() {
    //เมธอดสำหรับอัปเดตสถานะ: ใช้ setStae() เพื่อบอก Flutter ว่าสถานะมีการเปลี่ยนนแปลง
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter++;
      debugPrint('$_counter');
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
      debugPrint('$_counter');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          "Local State Counter",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "คุณกดปุ่มนี้มาหลายครั้งแล้ว:",
              style: TextStyle(color: Colors.purple, fontSize: 30),
            ),
            Text(_text, style: TextStyle(color: Colors.red, fontSize: 20)),
            Text(
              "$_counter",
              style: TextStyle(color: Colors.red, fontSize: 200),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            onPressed: () {
              _incrementCounter();
              debugPrint('$_counter');
            },
            backgroundColor: Colors.purple,
            tooltip: "นับขึ้น",
            child: Icon(Icons.add, color: Colors.white),
          ),
          FloatingActionButton(
            onPressed: _resetCounter,
            backgroundColor: Colors.purple,
            tooltip: "เริ่มใหม่",
            child: Icon(Icons.restore, color: Colors.white),
          ),
          FloatingActionButton(
            onPressed: _decrementCounter,
            backgroundColor: Colors.purple,
            tooltip: "นับลง",
            child: Icon(Icons.remove, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
