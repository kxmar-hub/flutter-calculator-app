import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = "";
  double firstNumber = 0;
  String operator = "";

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "";
        firstNumber = 0;
        operator = "";
      } else if (value == "+" ||
          value == "-" ||
          value == "×" ||
          value == "÷") {
        firstNumber = double.parse(display);
        operator = value;
        display = "";
      } else if (value == "=") {
        double secondNumber = double.parse(display);
        double result = 0;

        if (operator == "+") {
          result = firstNumber + secondNumber;
        } else if (operator == "-") {
          result = firstNumber - secondNumber;
        } else if (operator == "×") {
          result = firstNumber * secondNumber;
        } else if (operator == "÷") {
          result = firstNumber / secondNumber;
        }

        display = result.toString();
      } else {
        display += value;
      }
    });
  }

  Widget calcButton(String text) {
    return GestureDetector(
      onTap: () => buttonPressed(text),
      child: Container(
        width: 70,
        height: 70,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey[850],
          shape: BoxShape.circle,
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                display.isEmpty ? "0" : display,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 60,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton("7"),
                calcButton("8"),
                calcButton("9"),
                calcButton("÷"),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton("4"),
                calcButton("5"),
                calcButton("6"),
                calcButton("×"),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton("1"),
                calcButton("2"),
                calcButton("3"),
                calcButton("-"),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton("C"),
                calcButton("0"),
                calcButton("="),
                calcButton("+"),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}