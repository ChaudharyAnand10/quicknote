import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class FirebaseThings{

  static final FirebaseThings _instance = FirebaseThings._internal();

  // private constructor
  FirebaseThings._internal();


  factory FirebaseThings() {
    return _instance;
  }



  final FirebaseFirestore _db = FirebaseFirestore.instance;
  // User? user = FirebaseAuth.instance.currentUser;  // ---yha instace hai


  Future<void> addData(String title , String name) async{
    User? user = FirebaseAuth.instance.currentUser;

  // if(user != null){
  //   await _db.collection("users").add(
  //       {
  //         "title":title,
  //         "name":name,
  //         "uid": user!.uid,
  //
  //       }
  //   );
  // }


    await _db.collection("users").add(
        {
          "title":title,
          "name":name,
          "uid": user!.uid,

        }
    );

  }

  Stream<QuerySnapshot> getUsers() {
    User? user = FirebaseAuth.instance.currentUser;   // --yha instace hai

    return FirebaseFirestore.instance
        .collection('users')
        .where('uid', isEqualTo: user!.uid)
        .snapshots();
  }


  Future<void> deleteUser(String docId) async {
    await _db.collection("users").doc(docId).delete();
  }

}