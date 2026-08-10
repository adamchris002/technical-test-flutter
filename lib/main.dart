import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Technical Test'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  int _difference = 0;

  void _calculateDifference() {
    num value = num.parse(_controller.text);
    int originalNumber = _returnInt(value);
    int reversedNumber = _getReversedNumberValue(value);

    int difference = originalNumber - reversedNumber;
    setState(() {
      _difference = _convertToPositiveIfNegative(difference);
    });
  }

  int _getReversedNumberValue(num number) {
    int getInNumber = _returnInt(number);

    String makeToString = getInNumber.toString();
    String reversedNumberInString = "";

    for (int i = makeToString.runes.length - 1; i >= 0; i--) {
      reversedNumberInString += makeToString[i];
    }
    int reversedNumber = int.parse(reversedNumberInString);
    return reversedNumber;
  }

  int _returnInt(num number) {
    String makeToStringAndRemoveDot = number.toString().replaceAll('.', '');

    int numberValue = int.parse(makeToStringAndRemoveDot);
    return numberValue;
  }

  int _convertToPositiveIfNegative(int number) {
    if (number < 0) {
      int makePositive = number * -1;
      return makePositive;
    }
    return number;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [const Text("Number: ")],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        TextField(
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d*'),
                            ),
                          ],
                          controller: _controller,
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                width: 1,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                        Text('Result: $_difference'),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: _calculateDifference,
                      child: Text('submit'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
