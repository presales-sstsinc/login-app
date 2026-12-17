import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

// Demo credentials only. Nothing is sent over the network.
const String demoEmail = 'demo@example.com';
const String demoPassword = 'Demo@123';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Always publish the element tree, so Appium and QPilot can read it.
  SemanticsBinding.instance.ensureSemantics();
  runApp(const LoginDemoApp());
}

class LoginDemoApp extends StatelessWidget {
  const LoginDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  String _message = '';

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    FocusScope.of(context).unfocus();
    final String email = _email.text.trim();
    final String password = _password.text;
    setState(() {
      if (email.isEmpty || password.isEmpty) {
        _message = 'Enter email and password';
      } else if (email == demoEmail && password == demoPassword) {
        _message = 'Login successful';
      } else {
        _message = 'Invalid email or password';
      }
    });
  }

  // A label on its own, exposed through content-desc only.
  Widget _label(String text) =>
      Semantics(container: true, child: Text(text));

  // An unnamed view wrapping an input that has no id, hint or description.
  // This is deliberate: it reproduces the hard-to-locate fields.
  Widget _input(TextEditingController controller, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 20),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        child: TextField(
          controller: controller,
          obscureText: obscure,
          autocorrect: false,
          enableSuggestions: false,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 32),
              Semantics(
                container: true,
                child: Text(
                  'Welcome',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(height: 32),
              _label('Email *'),
              _input(_email),
              _label('Password *'),
              _input(_password, obscure: true),
              FilledButton(onPressed: _login, child: const Text('Login')),
              const SizedBox(height: 20),
              if (_message.isNotEmpty) _label(_message),
            ],
          ),
        ),
      ),
    );
  }
}
