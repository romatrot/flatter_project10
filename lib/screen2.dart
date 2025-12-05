import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {
  final String text;
  final double size;

  const Screen2({
    super.key,
    required this.text,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, "none"); // повернення без кнопок
        return false;
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Preview")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: TextStyle(fontSize: size),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context, "ok"),
                    child: const Text("Ok"),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context, "cancel"),
                    child: const Text("Cancel"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

