import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final loginOrEmailController = TextEditingController();
  final _api = ApiService();


  @override
  void dispose() {
    loginOrEmailController.dispose();
    super.dispose();
  }

  String? _validateLoginOrEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Field is required';
    }
    final emailRegEx = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (value.contains('@') && !emailRegEx.hasMatch(value.trim())) {
      return 'Invalid email';
    }
    return null;
  }

  Future<void> _tryReset() async {
    if (_formKey.currentState!.validate()) {
      await _api.sendReset(loginOrEmailController.text.trim());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password reset (dummy msg)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset password')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Login or email'),
                TextFormField(
                  controller: loginOrEmailController,
                  decoration:
                  const InputDecoration(hintText: 'Enter login or email'),
                  validator: _validateLoginOrEmail,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _tryReset,
                  child: const Text('Reset password'),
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
