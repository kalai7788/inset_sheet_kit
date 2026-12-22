import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inset_sheet_kit/inset_sheet_kit.dart';

void main() {
  testWidgets('sheet scrolls with an open keyboard', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(
      builder: (context) => TextButton(onPressed: () {
        showInsetSheet<void>(context: context, builder: (_) =>
          const SizedBox(height: 1200, child: Text('Address')));
      }, child: const Text('Open'))))));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(find.text('Address'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
