import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_button_lib/my_button_lib.dart';

void main() {
  group('CustomButton', () {
    testWidgets('menampilkan label dengan benar', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              label: 'Klik Saya',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Klik Saya'), findsOneWidget);
    });

    testWidgets('menggunakan warna custom', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              label: 'Merah',
              onPressed: () {},
              color: Colors.red,
            ),
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      final style = button.style!.backgroundColor!.resolve({});
      expect(style, Colors.red);
    });

    testWidgets('menggunakan border radius custom', (tester) async {
      final borderRadius = BorderRadius.circular(16);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              label: 'Radius',
              onPressed: () {},
              borderRadiusTanger: borderRadius,
            ),
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      final shape = button.style!.shape!.resolve({}) as RoundedRectangleBorder;
      expect(shape.borderRadius, borderRadius);
    });
  });

  group('CustomText', () {
    testWidgets('menampilkan teks dengan benar', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomText(text: 'Hello Library'),
          ),
        ),
      );

      expect(find.text('Hello Library'), findsOneWidget);
    });
  });
}
