import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_activity_app/main.dart';

void main() {
  testWidgets('App builds and shows key UI elements', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const MyApp());

    // Check that the title text appears
    expect(find.text('Activity AppBar'), findsOneWidget);

    // Check that bottom navigation icons are present
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.byIcon(Icons.settings), findsOneWidget);

    // Check that the blue text is present
    expect(find.text('This is a Blue Text'), findsOneWidget);
  });
}
