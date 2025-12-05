import 'package:flutter/material.dart';
import 'task1_2_product_card.dart';
import 'task1_3_like_button.dart';
import 'task1_4_interactive_like_button.dart';
import 'task1_5_text_form_field.dart';
import 'task2_2_counter_page.dart';
import 'task2_3_visibility_toggle.dart';
import 'task2_4_dynamic_list.dart';
import 'task2_5_color_box.dart';
import 'task3_2_greeting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widget Tasks',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TaskListScreen(),
    );
  }
}

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tasks = [
      TaskItem(
        title: 'Task 1.2: Product Card',
        description: 'StatelessWidget with product name and price',
        widget: const ProductCardDemo(),
      ),
      TaskItem(
        title: 'Task 1.3: Like Button (Non-Interactive)',
        description: 'StatefulWidget with state but no interaction',
        widget: const LikeButtonDemo(),
      ),
      TaskItem(
        title: 'Task 1.4: Interactive Like Button',
        description: 'StatefulWidget with setState toggle',
        widget: const InteractiveLikeButtonDemo(),
      ),
      TaskItem(
        title: 'Task 1.5: TextFormField with State',
        description: 'Form field with onChanged and setState',
        widget: const UserNameForm(),
      ),
      TaskItem(
        title: 'Task 2.2: Counter Page',
        description: 'Counter with increment and decrement buttons',
        widget: const CounterPage(),
      ),
      TaskItem(
        title: 'Task 2.3: Visibility Toggle',
        description: 'Toggle widget visibility with setState',
        widget: const VisibilityToggle(),
      ),
      TaskItem(
        title: 'Task 2.4: Dynamic List',
        description: 'Add items to list with TextField and Button',
        widget: const DynamicList(),
      ),
      TaskItem(
        title: 'Task 2.5: Color Box',
        description: 'Change container color with buttons',
        widget: const ColorBox(),
      ),
      TaskItem(
        title: 'Task 3.2: Greeting Widget',
        description: 'Parent-child data passing',
        widget: const GreetingParent(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widget Tasks'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(task.title),
              subtitle: Text(task.description),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => task.widget),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class TaskItem {
  final String title;
  final String description;
  final Widget widget;

  TaskItem({
    required this.title,
    required this.description,
    required this.widget,
  });
}
