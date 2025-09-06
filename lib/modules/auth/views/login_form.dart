import 'package:flutter/material.dart';

import '../../controllers/auth_controller.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _controller = AuthController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _emailCtrl,
          decoration: const InputDecoration(
            hintText: "Enter your email",
            prefixIcon: Icon(Icons.email, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _passwordCtrl,
          obscureText: true,
          decoration: const InputDecoration(
            hintText: "Enter your password",
            prefixIcon: Icon(Icons.lock, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            minimumSize: const Size(double.infinity, 50),
          ),
          onPressed: () {
            final success =
            _controller.login(_emailCtrl.text, _passwordCtrl.text);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(success ? "Login Success" : "Invalid login")),
            );
          },
          child: const Text("Login with Email"),
        ),
        const SizedBox(height: 15),
        const Text("OR", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 15),
        TextField(
          controller: _whatsappCtrl,
          decoration: const InputDecoration(
            hintText: "Eg. +910123456789",
            // prefixIcon: Icon(Icons.whatsapp, color: Colors.green),
          ),
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            minimumSize: const Size(double.infinity, 50),
          ),
          onPressed: () {
            final success = _controller.loginWithOtp(_whatsappCtrl.text);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(success
                      ? "OTP sent to ${_whatsappCtrl.text}"
                      : "User not found")),
            );
          },
          child: const Text("Login with OTP"),
        ),
      ],
    );
  }
}
