import 'package:flutter/material.dart';

class ColorBox extends StatefulWidget {
  const ColorBox({Key? key}) : super(key: key);

  @override
  State<ColorBox> createState() => _ColorBoxState();
}

class _ColorBoxState extends State<ColorBox> {
  Color _boxColor = Colors.grey;

  void _changeColor(Color color) {
    setState(() {
      _boxColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 2.5: Color Box'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: _boxColor,
                border: Border.all(color: Colors.black, width: 2),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.red),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text('Red'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.green),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text('Green'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.blue),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text('Blue'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
