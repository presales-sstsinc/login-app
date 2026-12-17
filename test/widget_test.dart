import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_login_demo/main.dart';
import 'package:flutter_test/flutter_test.dart';

bool _hasTextField(SemanticsNode node) {
  if (node.getSemanticsData().flagsCollection.isTextField) {
    return true;
  }
  return node
      .debugListChildrenInOrder(DebugSemanticsDumpOrder.traversalOrder)
      .any(_hasTextField);
}

void main() {
  for (final String label in <String>['Email *', 'Password *']) {
    testWidgets('"$label" is followed by an unnamed view with the input', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const LoginDemoApp());
      final SemanticsNode node = tester.getSemantics(find.text(label));
      expect(node.label, label);
      final List<SemanticsNode> siblings = node.parent!
          .debugListChildrenInOrder(DebugSemanticsDumpOrder.traversalOrder);
      final SemanticsNode next = siblings[siblings.indexOf(node) + 1];
      expect(next.label, isEmpty);
      expect(next.getSemanticsData().flagsCollection.isTextField, isFalse);
      expect(_hasTextField(next), isTrue);
    });
  }

  Future<void> login(WidgetTester tester, String email, String pass) async {
    await tester.pumpWidget(const LoginDemoApp());
    await tester.enterText(find.byType(TextField).at(0), email);
    await tester.enterText(find.byType(TextField).at(1), pass);
    await tester.tap(find.text('Login'));
    await tester.pump();
  }

  testWidgets('valid login', (WidgetTester tester) async {
    await login(tester, demoEmail, demoPassword);
    expect(find.text('Login successful'), findsOneWidget);
  });

  testWidgets('invalid login', (WidgetTester tester) async {
    await login(tester, demoEmail, 'wrong');
    expect(find.text('Invalid email or password'), findsOneWidget);
  });
}
