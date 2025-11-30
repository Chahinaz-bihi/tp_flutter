import 'package:flutter/material.dart';
import 'package:flutter_controle/screens/home.page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _passController = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  bool passwordvisibility = false;

  Future SignIn() async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passController.text.trim(),
      );

      if (userCredential.user != null) {
        // Naviguer vers la page Home (ou autre)
        Navigator.pushReplacementNamed(context, '/home');
      }
    } on FirebaseAuthException catch (e) {
      // Mot de passe incorrect
      if (e.code.contains("wrong-password")) {
        Fluttertoast.showToast(msg: "Mot de passe incorrect.");
      }

      // Email pas trouvé
      if (e.code.contains("user-not-found")) {
        Fluttertoast.showToast(msg: "Aucun compte trouvé avec cet email.");
      }

      // Email invalide
      if (e.code.contains("invalid-email")) {
        Fluttertoast.showToast(msg: "Email invalide.");
      }

      // Trop de tentatives
      if (e.code.contains("too-many-requests")) {
        Fluttertoast.showToast(msg: "Trop de tentatives. Réessayez plus tard.");
      }

      print(e);
    }
  }

  String? _validateEmail(String? value) {
    if ((value == null) || (value.isEmpty)) return 'Please enter your email';
    final emailpattern = r'^[^@]+@[^@]+\.[^@]+';
    final regexp = RegExp(emailpattern);
    if (!regexp.hasMatch(value)) return 'Enter a valid Email adress';
    return null;
  }

  String? _validatepass(String? value) {
    if ((value == null) || (value.isEmpty)) return 'Please enter your password';
    if (value.length > 6) {
      return 'Password must be at least 6 caracters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Login Page',
          style: TextStyle(color: Colors.black, fontSize: 40),
        ),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Form(
          key: _formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset("images/avatar.png", height: 150, width: 150),
              SizedBox(height: 10),
              Text(
                "Welcome Back !",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.pink,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  prefixIcon: Icon(Icons.email, color: Colors.red),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail,
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: !passwordvisibility,
                controller: _passController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  prefixIcon: Icon(Icons.password, color: Colors.red),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        passwordvisibility = !passwordvisibility;
                      });
                    },
                    icon: Icon(
                      passwordvisibility
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  ),
                ),
                validator: _validatepass,
              ),
              SizedBox(height: 50),
              ElevatedButton(
                onPressed: () {
                  SignIn();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Colors.pink,
                ),
                child: Text(
                  'Login',
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/register');
                },
                child: Text(
                  'Don\'t have an account? Register here',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
