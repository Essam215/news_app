import 'package:flutter/material.dart';

class Businessscreen extends StatelessWidget {
  const Businessscreen({super.key, required this.category});
  final String category;

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Business Screen')));
  }
}
