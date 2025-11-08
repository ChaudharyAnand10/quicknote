import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newappcheck/signin.dart';

import 'firebase_auth.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  double _opacity = 0.0; // initially invisible



  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 300),(){
      setState(() {
        _opacity = 1.0; // make visible after short delay

      });

    });
  }



  @override
  Widget build(BuildContext context) {
    final FirbaseAuthHelper authHelper = FirbaseAuthHelper();
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      resizeToAvoidBottomInset: false,

      body: Container(
        width: double.infinity,
        height: double.infinity,
          decoration: BoxDecoration(

            image: DecorationImage(
                image: AssetImage('assets/images/cute_girl.jpg'),
              fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha: 0.1),
                    BlendMode.darken)
            )
          ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [




                SizedBox(height: 30,),

                AnimatedOpacity(
                  opacity: _opacity,
                  duration: Duration(seconds: 2),
                  curve: Curves.easeInOut,
                  child: Container(
                    padding: EdgeInsets.all(20) ,
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "What I want to do tomorrow let's note it here .",
                      style: TextStyle(
                        fontFamily: 'Pacifico',
                        fontSize: 26,
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),




                const SizedBox(height: 60),
                TextField(
                  controller: _email,

                  decoration:  InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      labelStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,   // optional
                      fontWeight: FontWeight.bold, // optional
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  decoration:  InputDecoration(
                      labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    labelStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,   // optional
                      fontWeight: FontWeight.bold, // optional
                    ),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 12),


                ElevatedButton(
                  onPressed: () async{

                    User? user = await  authHelper.signUp(_email.text, _password.text);
                    if(user!=null){
                      _email.clear();
                      _password.clear();
                      Navigator.push(

                          context, MaterialPageRoute(builder: (context)=>SignInPage())
                      );

                    }
                    else{
                      showDialog(
                          context: context,
                          builder: (context) {
                            return  AlertDialog(
                              title: Text('kuchh galat hai'),
                              content: Text('check kar bhai kuchh galat hai '),

                            );

                          }
                          );
                    }

                  },
                  child: const Text("Sign Up"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Already have an account? Sign In"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}