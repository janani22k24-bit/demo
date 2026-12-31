import 'package:flutter_test/flutter_test.dart';
import 'package:hive_app/main.dart';

void main() {
  testWidgets('HIVE splash screen renders app name', (WidgetTester tester) async {
    await tester.pumpWidget(const HiveApp());
    expect(find.text('HIVE'), findsOneWidget);
    // Advance past the 2.8s splash timer so no pending timers remain.
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });
}
