import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_app/main.dart';
import 'package:hive_app/screens/registration_screen.dart';

void main() {
  testWidgets('HIVE splash screen renders app name', (WidgetTester tester) async {
    await tester.pumpWidget(const HiveApp());
    expect(find.text('HIVE'), findsOneWidget);
    // Advance past the 2.8s splash timer so no pending timers remain.
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets('Registration screen validates and submits', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: RegistrationScreen(nextScreen: HomeScreen()),
      ),
    );

    await tester.tap(find.byKey(const Key('registerButton')));
    await tester.pump();
    expect(find.text('Please enter your name'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('nameField')), 'Janani');
    await tester.enterText(find.byKey(const Key('emailField')), 'janani@hive.app');
    await tester.enterText(find.byKey(const Key('passwordField')), 'secret123');

    await tester.tap(find.byKey(const Key('registerButton')));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('Welcome to HIVE'), findsOneWidget);
  });
}
