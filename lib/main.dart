import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator — Maria Millington',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo)),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '';

  void _onPressed(String value) {
  setState(() {
    if (value == 'C') {
      _expression = '';
      _result = '';
    } else if (value == 'x^2') {
      try {
        final exp = Expression.parse(_expression.isEmpty ? '0' : _expression);
        final evaluator = const ExpressionEvaluator();
        final evalResult = evaluator.eval(exp, {}) as num;
        _result = (evalResult * evalResult).toString();
      } catch (_) {
        _result = 'Error';
      }
    } else if (value == '=') {
      try {
        final exp = Expression.parse(_expression.isEmpty ? '0' : _expression);
        final evaluator = const ExpressionEvaluator();
        final evalResult = evaluator.eval(exp, {});
        _result = evalResult.toString();
      } catch (_) {
        _result = 'Error';
      }
    } else {
      _expression += value;
    }
  });
}

  @override
  Widget build(BuildContext context) {
    final buttons = [
      '7','8','9','/',
      '4','5','6','*',
      '1','2','3','-',
      '0','C','=','+', 
      'x^2'
    ];


    return Scaffold(
      appBar: AppBar(title: const Text('Calculator — Maria Millington')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                _expression + (_result.isNotEmpty ? ' = $_result' : ''),
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 1.5,
            ),
            itemCount: buttons.length,
            itemBuilder: (context, index) {
              final value = buttons[index];
              return ElevatedButton(
                onPressed: () => _onPressed(value),
                child: Text(value, style: const TextStyle(fontSize: 24)),
              );
            },
          ),
        ],
      ),
    );
  }
}
