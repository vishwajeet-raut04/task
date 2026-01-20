import 'package:flutter/material.dart';
import 'folder1.dart';
import 'folder2.dart';
import 'folder3.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Calculator());
  }
}

class Calculator extends StatefulWidget {
  @override
  _CalculatorState createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  TextEditingController controller = TextEditingController();

  void checkAnswer(String expression) {
    try {
      double result = calculate(expression);

      // 🎯 Hidden Logic
      if (result == 4) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Folder1()));
      } else if (result == 9) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Folder2()));
      } else if (result == 2) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Folder3()));
      }
    } catch (e) {
      print("Invalid Expression");
    }
  }

  double calculate(String exp) {
    if (exp.contains('+')) {
      var p = exp.split('+');
      return double.parse(p[0]) + double.parse(p[1]);
    }
    if (exp.contains('*')) {
      var p = exp.split('*');
      return double.parse(p[0]) * double.parse(p[1]);
    }
    if (exp.contains('/')) {
      var p = exp.split('/');
      return double.parse(p[0]) / double.parse(p[1]);
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Secret Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter expression (ex: 2+2)",
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                checkAnswer(controller.text);
              },
              child: Text("Calculate"),
            ),
          ],
        ),
      ),
    );
  }
}
