import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'login_screen.dart';

class SuccessScreen extends StatelessWidget {
  final UserModel user;

  const SuccessScreen({
    super.key,
    required this.user,
  });

  void _logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSuccessIcon(),
              const SizedBox(height: 24),
              _buildSuccessTitle(),
              const SizedBox(height: 16),
              _buildWelcomeText(),
              const SizedBox(height: 48),
              _buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Icon(
      Icons.check_circle,
      size: 100,
      color: Colors.green[600],
    );
  }

  Widget _buildSuccessTitle() {
    return const Text(
      'Login Successful!',
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Text(
      'Welcome, ${user.fullName}',
      key: const Key('welcomeText'),
      style: const TextStyle(fontSize: 20),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return ElevatedButton(
      key: const Key('logoutButton'),
      onPressed: () => _logout(context),
      child: const Text('Logout'),
    );
  }
}
