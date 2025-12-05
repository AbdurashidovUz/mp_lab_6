import 'package:flutter/material.dart';

class Greeting extends StatelessWidget {
  final String name;

  const Greeting({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      'Hello, $name',
      style: const TextStyle(fontSize: 24),
    );
  }
}

class GreetingParent extends StatefulWidget {
  const GreetingParent({Key? key}) : super(key: key);

  @override
  State<GreetingParent> createState() => _GreetingParentState();
}

class _GreetingParentState extends State<GreetingParent> {
  String _name = 'Guest';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 3.2: Greeting Widget'),
      ),
      body: Center(
        child: Greeting(name: _name),
      ),
    );
  }
}
