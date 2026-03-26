import 'package:flutter/material.dart';

class DialPage extends StatefulWidget {
  const DialPage({super.key});

  @override
  State<DialPage> createState() => _DialPageState();
}

class _DialPageState extends State<DialPage> {
  String number = "";

  void addNumber(String digit) {
    setState(() {
      number += digit;
    });
  }

  void deleteNumber() {
    if (number.isNotEmpty) {
      setState(() {
        number = number.substring(0, number.length - 1);
      });
    }
  }

  Widget buildButton(String text) {
    return GestureDetector(
      onTap: () => addNumber(text),
      child: Container(
        margin: const EdgeInsets.all(8),
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          number,
          style: const TextStyle(fontSize: 32),
        ),
        const SizedBox(height: 20),

        Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (var i = 1; i <= 9; i++) buildButton(i.toString()),
            buildButton('*'),
            buildButton('0'),
            buildButton('#'),
          ],
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Calling $number')),
                );
              },
              backgroundColor: Colors.green,
              child: const Icon(Icons.call),
            ),
            const SizedBox(width: 20),
            FloatingActionButton(
              onPressed: deleteNumber,
              backgroundColor: Colors.red,
              child: const Icon(Icons.backspace),
            ),
          ],
        )
      ],
    );
  }
}