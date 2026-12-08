// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_game/view/firstscreen_view.dart';

void main() {
  testWidgets('player can choose a number and restart the game', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: FirstscreenView()),
    );

    expect(find.text('Number Generator'), findsOneWidget);
    expect(find.text('Pick the larger number'), findsOneWidget);
    expect(find.text('Round: 0 / 10'), findsOneWidget);

    await tester.tap(find.byType(OutlinedButton).first);
    await tester.pump();

    expect(find.text('Round: 1 / 10'), findsOneWidget);
    expect(
      find.text('Correct:  1').evaluate().isNotEmpty ||
          find.text('Incorrect:  1').evaluate().isNotEmpty,
      isTrue,
    );

    await tester.ensureVisible(find.text('Restart'));
    await tester.tap(find.text('Restart'));
    await tester.pump();

    expect(find.text('Round: 0 / 10'), findsOneWidget);
    expect(find.text('Pick the larger number'), findsOneWidget);
  });
}
