import 'package:flutter/material.dart';
import 'button_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String display = '0';
  double? firstValue;
  String? operator;
  bool shouldClear = false;

  void inputNumber(String number) {
    setState(() {
      if (shouldClear || display == '0') {
        display = number;
        shouldClear = false;
      } else {
        display += number;
      }
    });
  }

  void inputOperator(String op) {
    setState(() {
      firstValue = double.tryParse(display);
      operator = op;
      shouldClear = true;
    });
  }

  void calculateResult() {
    if (firstValue == null || operator == null) return;

    final secondValue = double.tryParse(display);
    if (secondValue == null) return;

    double res = 0;
    switch (operator) {
      case '+': res = firstValue! + secondValue; break;
      case '-': res = firstValue! - secondValue; break;
      case '×': res = firstValue! * secondValue; break;
      case '÷':
        res = secondValue == 0 ? double.nan : firstValue! / secondValue;
        break;
    }

    setState(() {
      display = res.isNaN ? 'Ошибка' :
      (res % 1 == 0 ? res.toInt().toString() : res.toString());
      firstValue = null;
      operator = null;
      shouldClear = true;
    });
  }

  void clear() {
    setState(() {
      display = '0';
      firstValue = null;
      operator = null;
      shouldClear = false;
    });
  }

  Widget buildRow(List<Widget> children) =>
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: children);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  display,
                  style: const TextStyle(fontSize: 48, color: Colors.white),
                ),
              ),
            ),
            buildRow([
              ButtonWidget(text: 'C', color: Colors.grey, onTap: clear),
              ButtonWidget(text: '÷', color: Colors.orange, onTap: () => inputOperator('÷')),
              ButtonWidget(text: '×', color: Colors.orange, onTap: () => inputOperator('×')),
              ButtonWidget(text: '-', color: Colors.orange, onTap: () => inputOperator('-')),
            ]),
            buildRow([
              ButtonWidget(text: '7', onTap: () => inputNumber('7')),
              ButtonWidget(text: '8', onTap: () => inputNumber('8')),
              ButtonWidget(text: '9', onTap: () => inputNumber('9')),
              ButtonWidget(text: '+', color: Colors.orange, onTap: () => inputOperator('+')),
            ]),
            buildRow([
              ButtonWidget(text: '4', onTap: () => inputNumber('4')),
              ButtonWidget(text: '5', onTap: () => inputNumber('5')),
              ButtonWidget(text: '6', onTap: () => inputNumber('6')),
              ButtonWidget(text: '=', color: Colors.orange, onTap: calculateResult),
            ]),
            buildRow([
              ButtonWidget(text: '1', onTap: () => inputNumber('1')),
              ButtonWidget(text: '2', onTap: () => inputNumber('2')),
              ButtonWidget(text: '3', onTap: () => inputNumber('3')),
              ButtonWidget(text: '0', onTap: () => inputNumber('0')),
            ]),
          ],
        ),
      ),
    );
  }
}
