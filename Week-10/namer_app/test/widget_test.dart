import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:namer_app/main.dart';

void main() {
  testWidgets('App shows a word pair card and a Next button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(BigCard), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(
      find.byIcon(Icons.favorite),
      findsNWidgets(2),
    ); // rail icon + Like icon

    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(find.text('Next'), findsOneWidget);

    // Open the Favorites page from the navigation rail.
    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pumpAndSettle();
    expect(find.text('You have 1 favorites:'), findsOneWidget);
  });
}
