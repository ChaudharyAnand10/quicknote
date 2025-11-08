import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirbaseAuthHelper{

  static final  FirbaseAuthHelper _authinstance = FirbaseAuthHelper._internal();


  FirbaseAuthHelper._internal();

  factory FirbaseAuthHelper(){
    return _authinstance ;
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signUp(String email , String password) async{
    try{
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);

      return userCredential.user;


    }catch(e){
      print("error : $e");
      return null;
    }
  }

  Future<User?> signIn(String email , String password) async{
    try{
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      print(userCredential.user);
      return userCredential.user;

    }catch(e){
      print("error : $e");
      return null;

    }

  }

  Future<void> signOut() async{
    await _auth.signOut();


  }

  Future<void> forgetPassword(String email) async {
    return _auth.sendPasswordResetEmail(email: email);
  }







}