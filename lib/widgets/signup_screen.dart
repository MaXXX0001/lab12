import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final _api = ApiService();

  @override
  void dispose() {
    nameController.dispose();
    loginController.dispose();
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegEx = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegEx.hasMatch(value.trim())) {
      return 'Invalid email';
    }
    return null;
  }

  Future<void> _trySignup() async {
    if (_formKey.currentState!.validate()) {
      await _api.sendSignup(
        name: nameController.text.trim(),
        login: loginController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Signup successful (dummy message)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Name'),
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(hintText: 'Enter name'),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Name is required'
                      : null,
                ),
                const SizedBox(height: 16),
                const Text('Login'),
                TextFormField(
                  controller: loginController,
                  decoration: const InputDecoration(hintText: 'Enter login'),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Login is required'
                      : null,
                ),
                const SizedBox(height: 16),
                const Text('Email'),
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(hintText: 'Enter email'),
                  validator: _validateEmail,
                ),
                const SizedBox(height: 16),
                const Text('Password'),
                TextFormField(
                  controller: passwordController,
                  decoration: const InputDecoration(hintText: 'Enter password'),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 7) {
                      return 'Minimum 7 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _trySignup,
                  child: const Text('Create account'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
