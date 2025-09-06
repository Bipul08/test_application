import 'package:flutter/material.dart';
import 'signup_form.dart';
import 'login_form.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "YoForex AI",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTag("AI-Powered", Colors.green),
                  const SizedBox(width: 8),
                  _buildTag("Real-time", Colors.blue),
                ],
              ),
              const SizedBox(height: 30),

              // Toggle buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        !isLogin ? Colors.blue : Colors.transparent,
                      ),
                      onPressed: () => setState(() => isLogin = false),
                      child: const Text("Sign Up"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        isLogin ? Colors.blue : Colors.transparent,
                      ),
                      onPressed: () => setState(() => isLogin = true),
                      child: const Text("Login"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // Show form
              isLogin ? const LoginForm() : const SignUpForm(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }
}
