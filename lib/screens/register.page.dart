import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_controle/screens/home.page.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nomController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmpassController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  bool passwordvisibility = false;
  bool passwordvisibility2 = false;

  String? _validateEmail(String? value) {
    if ((value == null) || (value.isEmpty)) return 'Please enter your email';
    final emailpattern = r'^[^@]+@[^@]+\.[^@]+';
    final regexp = RegExp(emailpattern);
    if (!regexp.hasMatch(value)) return 'Enter a valid Email adress';
    return null;
  }

  Future SignUp() async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passController.text.trim(),
          );
      if (userCredential.user != null) {
        // Naviguer vers la page de connexion (login)
        Navigator.pushReplacementNamed(context, '/login');
      }
    } on FirebaseAuthException catch (e) {
      // Mdp De Moins De 6 Caractères
      if (e.code.contains("weak-password")) {
        Fluttertoast.showToast(
          msg: "Votre mot de passe doit contenir au moins 6 caractères.",
        );
      }
      // Email Au Mauvais Format
      if (e.code.contains("invalid-email")) {
        Fluttertoast.showToast(msg: "Votre email n'a pas un format valide.");
        // Adresse Déjà Utilisé
        if (e.code.contains("email-already-in-use"))
          Fluttertoast.showToast(msg: "Cette adresse mail est déjà utilisée.");
      }
      print(e);
    }
  }

  String? _validatepass(String? value) {
    if ((value == null) || (value.isEmpty)) return 'Please enter your password';
    if (value.length > 6) {
      return 'Password must be at least 6 caracters';
    }
    return null;
  }

  String? _validateconfirmpassword(String? value) {
    if ((value == null) || (value.isEmpty))
      return 'Please enter your Confirm password';
    if (value != _passController.text) return 'Passwords do not match';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Register Page',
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
              Text(
                "Register Now !",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.pink,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 50),
              TextFormField(
                controller: _nomController,
                decoration: InputDecoration(
                  labelText: 'Nom Complet',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  prefixIcon: Icon(Icons.person, color: Colors.red),
                ),
                keyboardType: TextInputType.name,
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  prefixIcon: Icon(Icons.mail, color: Colors.red),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail,
              ),
              SizedBox(height: 30),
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
              SizedBox(height: 30),
              TextFormField(
                obscureText: !passwordvisibility2,
                controller: _confirmpassController,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  prefixIcon: Icon(Icons.password, color: Colors.red),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        passwordvisibility2 = !passwordvisibility2;
                      });
                    },
                    icon: Icon(
                      passwordvisibility2
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  ),
                ),
                validator: _validateconfirmpassword,
              ),

              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  SignUp();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Colors.pink,
                ),
                child: Text(
                  'Register',
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
              ),
              SizedBox(height: 30),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
                child: Text(
                  'already have an account,Login here !',
                  style: TextStyle(
                    color: Colors.pinkAccent,
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
