import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_bookstore_frontend/main.dart';
import 'package:online_bookstore_frontend/pages/home_page.dart';
import 'package:online_bookstore_frontend/pages/login_page.dart';
import 'package:online_bookstore_frontend/pages/create_account_page.dart';

void main() {
  testWidgets('Account pages open from home and support back navigation', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CustomerHomePage), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Log In'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Create Account'));
    await tester.pumpAndSettle();
    expect(find.byType(CreateAccountPage), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Full Name'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(CustomerHomePage), findsOneWidget);
  });
}
