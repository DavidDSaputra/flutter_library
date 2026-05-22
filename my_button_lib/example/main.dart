import 'package:flutter/material.dart';
import 'package:my_button_lib/my_button_lib.dart';

void main() {
  runApp(const ExampleApp());
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Button Lib'),
        ),
        body: Center(
          child: CustomButton(
            label: 'Klik Saya',
            color: Colors.green,
            borderRadiusTanger: BorderRadius.circular(8),
            onPressed: () {
              debugPrint('Tombol ditekan!');
            },
          ),
        ),
      ),
    );
  }
}
