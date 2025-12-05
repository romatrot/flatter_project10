import 'package:flutter/material.dart';
import 'screen2.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  final TextEditingController _controller = TextEditingController();
  double _size = 20;

  Future<void> _goToPreview() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Screen2(
          text: _controller.text,
          size: _size,
        ),
      ),
    );

    // Обробка результату навігації
    String message;

    if (result == "ok") {
      message = "Cool!";
    } else if (result == "cancel") {
      message = "Let's try something else";
    } else {
      message = "Don't know what to say";
    }

    _showDialog(message);
  }

  void _showDialog(String text) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(text),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen 1")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: "Enter text"),
            ),

            const SizedBox(height: 20),

            Text("Size: ${_size.toStringAsFixed(0)}",
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Slider(
              value: _size,
              min: 10,
              max: 60,
              onChanged: (v) => setState(() => _size = v),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _goToPreview,
              child: const Text("Preview"),
            ),
          ],
        ),
      ),
    );
  }
}
