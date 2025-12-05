import 'package:flutter/material.dart';

class InteractiveLikeButton extends StatefulWidget {
  const InteractiveLikeButton({Key? key}) : super(key: key);

  @override
  State<InteractiveLikeButton> createState() => _InteractiveLikeButtonState();
}

class _InteractiveLikeButtonState extends State<InteractiveLikeButton> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        size: 48,
      ),
      color: _isLiked ? Colors.red : Colors.grey,
      onPressed: _toggleLike,
    );
  }
}

class InteractiveLikeButtonDemo extends StatelessWidget {
  const InteractiveLikeButtonDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 1.4: Interactive Like Button'),
      ),
      body: const Center(
        child: InteractiveLikeButton(),
      ),
    );
  }
}
