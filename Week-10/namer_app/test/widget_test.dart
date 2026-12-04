import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:namer_app/main.dart';

void main() {
  testWidgets('App shows a word pair card and a Next button', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(BigCard), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(find.text('Next'), findsOneWidget);
  });
}
