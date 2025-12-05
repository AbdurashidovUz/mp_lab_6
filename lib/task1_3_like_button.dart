import 'package:flutter/material.dart';

class LikeButton extends StatefulWidget {
  const LikeButton({Key? key}) : super(key: key);

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Icon(
      _isLiked ? Icons.favorite : Icons.favorite_border,
      color: _isLiked ? Colors.red : Colors.grey,
      size: 48,
    );
  }
}

class LikeButtonDemo extends StatelessWidget {
  const LikeButtonDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 1.3: Like Button (Non-Interactive)'),
      ),
      body: const Center(
        child: LikeButton(),
      ),
    );
  }
}
