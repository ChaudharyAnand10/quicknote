
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newappcheck/signup.dart';

import 'firebase_auth.dart';
import 'forget_passwordpage.dart';
import 'homepage.dart';
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    final FirbaseAuthHelper _authinstance = FirbaseAuthHelper();
    return Scaffold(
      appBar: AppBar(title: const Text("Sign In")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _password,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () async{
                    User? user = await _authinstance.signIn(_email.text, _password.text);
                    if(user != null){
                      _email.clear();
                      _password.clear();
                      Navigator.pushReplacement(context,  MaterialPageRoute(builder: (context)=> Homepage()));
                    } else {
                      showDialog(
                        context: context,
                        builder: (context){
                          return AlertDialog(
                            title: const Text('Login Failed'),
                            content: const Text('Email ya password galat hai.'),
                            actions: [
                              TextButton(
                                onPressed: ()=> Navigator.pop(context),
                                child: const Text('OK'),
                              ),
                            ],
                          );
                        },
                      );
                    }



                  },
                  child: const Text("Sign In"),
                ),
                SizedBox(width: 50,),
                ElevatedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (contex)=>ForgetPasswordPage()));
                  },
                 child: Text("forget Password" )
                )
              ],
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignUpPage()),
                );
              },
              child: const Text("Don’t have an account? Sign Up"),
            )
          ],
        ),
      ),
    );
  }
}
