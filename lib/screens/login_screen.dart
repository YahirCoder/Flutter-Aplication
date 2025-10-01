import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();

  bool _isValidPassword(String password) {
    // Reglas de validación
    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasLowercase = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'[0-9]'));
    final hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    final hasMinLength = password.length >= 8;

    return hasUppercase &&
        hasLowercase &&
        hasDigit &&
        hasSpecialChar &&
        hasMinLength;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Login"), backgroundColor: Colors.deepPurple),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Ingresa tu contraseña:",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  hintText: "Contraseña",
                  hintStyle: const TextStyle(color: Colors.grey),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "La contraseña no puede estar vacía";
                  } else if (!_isValidPassword(value)) {
                    return "Debe tener mayúscula, minúscula, número, caracter especial y mínimo 8 caracteres";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Si pasa la validación, ir a HomeScreen
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  }
                },
                child: const Text("Ingresar", style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              // Feedback visual
              ValueListenableBuilder(
                valueListenable: _passwordController,
                builder: (context, TextEditingValue value, child) {
                  final password = value.text;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Requisitos:",
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      _buildRequirement("Al menos 1 mayúscula", RegExp(r'[A-Z]').hasMatch(password)),
                      _buildRequirement("Al menos 1 minúscula", RegExp(r'[a-z]').hasMatch(password)),
                      _buildRequirement("Al menos 1 número", RegExp(r'[0-9]').hasMatch(password)),
                      _buildRequirement("Al menos 1 caracter especial", RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)),
                      _buildRequirement("Mínimo 8 caracteres", password.length >= 8),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRequirement(String text, bool met) {
    return Row(
      children: [
        Icon(met ? Icons.check_circle : Icons.cancel,
            color: met ? Colors.green : Colors.red, size: 18),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(color: met ? Colors.green : Colors.red),
        ),
      ],
    );
  }
}
