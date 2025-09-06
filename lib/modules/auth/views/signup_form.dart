import 'package:flutter/material.dart';
import '../../controllers/auth_controller.dart';
import '../models/user_model.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _controller = AuthController();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _nameCtrl,
          decoration: const InputDecoration(
            hintText: "Enter your full name",
            prefixIcon: Icon(Icons.person, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _emailCtrl,
          decoration: const InputDecoration(
            hintText: "Enter your email",
            prefixIcon: Icon(Icons.email, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _whatsappCtrl,
          decoration: const InputDecoration(
            hintText: "Eg. +910234567890",
            // prefixIcon: Icon(Icons.whatsapp, color: Colors.green),
          ),
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _passwordCtrl,
          obscureText: true,
          decoration: const InputDecoration(
            hintText: "Create a strong password",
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
            final user = UserModel(
              fullName: _nameCtrl.text,
              email: _emailCtrl.text,
              whatsapp: _whatsappCtrl.text,
              password: _passwordCtrl.text,
            );
            _controller.signUp(user);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Account Created")),
            );
          },
          child: const Text("Create Account"),
        ),
      ],
    );
  }
}
