import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_counter_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

  // Verify that our counter starts at 0 by checking the Text widget identified by key.
  final counterFinder = find.byKey(const Key('counterText'));
  expect(counterFinder, findsOneWidget);
  final Text counterTextWidget = tester.widget<Text>(counterFinder);
  expect(counterTextWidget.data, '0');

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented by checking the Text widget identified by key.
    final Text updatedCounterTextWidget = tester.widget<Text>(counterFinder);
    expect(updatedCounterTextWidget.data, '1');
  });
}
