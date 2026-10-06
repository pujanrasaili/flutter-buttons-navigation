import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_buttons_navigation/main.dart';

void main() {
  testWidgets('Login opens Button Gallery', (WidgetTester tester) async {
    await tester.pumpWidget(const ButtonsApp());

    // login screen is shown first
    expect(find.text('Welcome Back'), findsOneWidget);

    // press login
    await tester.tap(find.byIcon(Icons.login));
    await tester.pumpAndSettle();

    // gallery should be open now
    expect(find.text('Button Gallery'), findsOneWidget);
  });
}