import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";
  String current = "";
  String expression = "";

  double num1 = 0;
  double num2 = 0;

  String operation = "";

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        output = "0";
        current = "";
        expression = "";

        num1 = 0;
        num2 = 0;
        operation = "";
      } else if (value == "+" || value == "-" || value == "×" || value == "÷") {
        num1 = double.parse(current);

        operation = value;

        expression = "$current $operation";

        current = "";
      } else if (value == "⌫") {
        if (current.isNotEmpty) {
          current = current.substring(0, current.length - 1);

          if (current.isEmpty) {
            current = "";
            output = "0";
          } else {
            output = current;
          }

          if (operation.isNotEmpty) {
            expression = "$num1 $operation $current";
          } else {
            expression = current;
          }
        }
      } else if (value == "=") {
        num2 = double.parse(current);

        double result = 0;

        if (operation == "+") {
          result = num1 + num2;
        }

        if (operation == "-") {
          result = num1 - num2;
        }

        if (operation == "×") {
          result = num1 * num2;
        }

        if (operation == "÷") {
          result = num1 / num2;
        }

        expression =
            "${formatNumber(num1)} "
            "$operation "
            "${formatNumber(num2)} ";

        output = formatNumber(result);

        current = output;
      } else {
        current += value;

        output = current;

        if (operation.isNotEmpty) {
          expression = "$num1 $operation $current";
        } else {
          expression = current;
        }
      }
    });
  }

  String formatNumber(double number) {
    if (number == number.toInt()) {
      return number.toInt().toString();
    } else {
      return number.toString();
    }
  }

  Widget buildButton(String text, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    expression,
                    style: TextStyle(fontSize: 28, color: Colors.grey),
                  ),

                  SizedBox(height: 10),

                  Text(
                    output,
                    style: TextStyle(
                      fontSize: 50,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildButton("7", Colors.grey.shade800),
                  buildButton("8", Colors.grey.shade800),
                  buildButton("9", Colors.grey.shade800),
                  buildButton("⌫", Colors.blueGrey),
                  buildButton("C", Colors.red),
                ],
              ),

              Row(
                children: [
                  buildButton("4", Colors.grey.shade800),
                  buildButton("5", Colors.grey.shade800),
                  buildButton("6", Colors.grey.shade800),
                  buildButton("+", Colors.orange),

                  buildButton("×", Colors.orange),
                ],
              ),

              Row(
                children: [
                  buildButton("1", Colors.grey.shade800),
                  buildButton("2", Colors.grey.shade800),
                  buildButton("3", Colors.grey.shade800),
                  buildButton("÷", Colors.orange),
                  buildButton("-", Colors.orange),
                ],
              ),

              Row(
                children: [
                  buildButton("0", Colors.grey.shade800),

                  buildButton("=", Colors.green),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
