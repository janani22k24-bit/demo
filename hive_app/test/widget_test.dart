import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_app/main.dart';
import 'package:hive_app/screens/home_dashboard_screen.dart';
import 'package:hive_app/screens/login_screen.dart';
import 'package:hive_app/screens/registration_screen.dart';

void main() {
  testWidgets('HIVE splash screen renders app name', (WidgetTester tester) async {
    await tester.pumpWidget(const HiveApp());
    expect(find.text('HIVE'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets('Registration screen validates and submits', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: RegistrationScreen(nextScreen: HomeDashboardScreen()),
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

    expect(find.text('Daily Habits'), findsOneWidget);
  });

  testWidgets('Login screen validates, opens forgot password, and signs in',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginScreen(nextScreen: HomeDashboardScreen()),
      ),
    );

    await tester.tap(find.byKey(const Key('forgotPasswordButton')));
    await tester.pumpAndSettle();
    expect(find.text('Reset Password'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('resetEmailField')),
      'janani@hive.app',
    );
    await tester.tap(find.byKey(const Key('sendResetButton')));
    await tester.pumpAndSettle();
    expect(
      find.text('Password reset link sent to janani@hive.app'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const Key('loginEmailField')),
      'janani@hive.app',
    );
    await tester.enterText(
      find.byKey(const Key('loginPasswordField')),
      'secret123',
    );
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('Daily Habits'), findsOneWidget);
  });

  testWidgets('Home dashboard shows habits, completed tasks, progress, and streaks',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeDashboardScreen(),
      ),
    );

    expect(find.text('Completed Tasks'), findsOneWidget);
    expect(find.text('Streaks'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Daily Habits'), findsOneWidget);
    expect(find.text('2 / 4'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('7 Days'), findsOneWidget);

    await tester.tap(find.byKey(const Key('habit_3')));
    await tester.pump();

    expect(find.text('3 / 4'), findsOneWidget);
    expect(find.text('75%'), findsOneWidget);
  });

  testWidgets('Create habit flow adds new habit to dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeDashboardScreen(),
      ),
    );

    await tester.tap(find.byKey(const Key('addHabitFab')));
    await tester.pumpAndSettle();

    expect(find.text('Create Habit'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('habitNameField')),
      'Evening Meditation',
    );
    await tester.tap(find.byKey(const Key('category_Mindfulness')));
    await tester.enterText(
      find.byKey(const Key('habitGoalField')),
      '10 Mins',
    );

    await tester.tap(find.byKey(const Key('saveHabitButton')));
    await tester.pumpAndSettle();

    expect(find.text('2 / 5'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Evening Meditation'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Evening Meditation'), findsOneWidget);
    expect(find.text('Mindfulness • Goal: 10 Mins'), findsOneWidget);
  });

  testWidgets('Manage habits supports editing and deleting habits',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeDashboardScreen(),
      ),
    );

    // Edit habit 1
    await tester.tap(find.byKey(const Key('edit_habit_1')));
    await tester.pumpAndSettle();
    expect(find.text('Edit Habit'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('habitNameField')),
      'Morning Water',
    );
    await tester.tap(find.byKey(const Key('saveHabitButton')));
    await tester.pumpAndSettle();

    expect(find.text('Morning Water'), findsOneWidget);
    expect(find.text('Morning Hydration'), findsNothing);

    // Delete habit 2
    await tester.tap(find.byKey(const Key('delete_habit_2')));
    await tester.pump();

    expect(find.text('20 Min Deep Focus'), findsNothing);
    expect(find.text('1 / 3'), findsOneWidget);
  });
}
