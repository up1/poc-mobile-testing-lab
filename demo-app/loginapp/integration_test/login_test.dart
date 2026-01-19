import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:loginapp/main.dart';

void main() {
  patrolTest('Login flow tests', ($) async {
    // Test 1: Login page should display all required elements
    await $.pumpWidgetAndSettle(const MyApp());
    expect($(const Key('usernameField')), findsOneWidget);
    expect($(const Key('passwordField')), findsOneWidget);
    expect($(const Key('loginButton')), findsOneWidget);
    expect($('Login'), findsWidgets);

    // Test 2: Should show validation error when username is empty
    await $(const Key('loginButton')).tap();
    expect($('Username is required'), findsOneWidget);

    // Test 3: Should show validation error when username is too short
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('usernameField')).enterText('abc');
    await $(const Key('loginButton')).tap();
    expect($('Username must be 5-15 characters'), findsOneWidget);

    // Test 4: Should show validation error when username contains non-letters
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('usernameField')).enterText('user123');
    await $(const Key('loginButton')).tap();
    expect($('Username must contain only letters (A-Z, a-z)'), findsOneWidget);

    // Test 5: Should show validation error when password is empty
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('usernameField')).enterText('validuser');
    await $(const Key('loginButton')).tap();
    expect($('Password is required'), findsOneWidget);

    // Test 6: Should show validation error when password is too short
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('usernameField')).enterText('validuser');
    await $(const Key('passwordField')).enterText('short');
    await $(const Key('loginButton')).tap();
    expect($('Password must be at least 8 characters'), findsOneWidget);

    // Test 7: Should toggle password visibility
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('passwordField')).enterText('testpassword');
    await $(Icons.visibility_off).tap();
    expect($(Icons.visibility), findsOneWidget);

    // Test 8: Should show error dialog on login failure
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('usernameField')).enterText('invaliduser');
    await $(const Key('passwordField')).enterText('wrongpassword');
    await $(const Key('loginButton')).tap();
    await $.pump(const Duration(seconds: 5));
    expect($('Login Failed'), findsOneWidget);
    expect($('Can not login to system'), findsOneWidget);
    await $('Try Again').tap();

    // Test 9: Should navigate to success page on successful login
    await $.pumpWidgetAndSettle(const MyApp());
    await $(const Key('usernameField')).enterText('emilys');
    await $(const Key('passwordField')).enterText('emilyspass');
    await $(const Key('loginButton')).tap();
    await $.pump(const Duration(seconds: 5));
    expect($('Login Successful!'), findsOneWidget);
    expect($(const Key('welcomeText')), findsOneWidget);
    expect($('Welcome, Emily Johnson'), findsOneWidget);

    // Test 10: Should navigate back to login page on logout
    await $(const Key('logoutButton')).tap();
    await $.pumpAndSettle();
    expect($(const Key('usernameField')), findsOneWidget);
    expect($(const Key('passwordField')), findsOneWidget);
  });
}
