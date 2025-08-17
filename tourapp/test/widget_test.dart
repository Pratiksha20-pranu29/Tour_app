import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tour_recommendation_app/main.dart';

void main() {
  testWidgets('App loads and shows home screen message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Check for the welcome text
    expect(find.text('Welcome! Start planning your tour!'), findsOneWidget);
  });
}
