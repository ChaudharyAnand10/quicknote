import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:newappcheck/signin.dart';

import 'firebase_auth.dart';
import 'firebase_things.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  void _showTopAlert(BuildContext context) {
    Flushbar(
      message: "⚠ Please fill all fields",
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 3),
      flushbarPosition: FlushbarPosition.TOP, // 👈 AppBar ke niche se aayega
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(8),
      icon: const Icon(Icons.error, color: Colors.white),
    ).show(context); // 👈 yha se show hota hai
  }


  @override

  Widget build(BuildContext context) {

    final FirebaseThings firebaseHelper = FirebaseThings();
    User? user = FirebaseAuth.instance.currentUser;
    final FirbaseAuthHelper firebaseAuth = FirbaseAuthHelper();







    String? titleError;
    String? nameError;



    final TextEditingController  _titlecontroller= TextEditingController();
    final TextEditingController _nameController = TextEditingController();


    return Scaffold(
      appBar: AppBar(

        centerTitle: true,
        title: Text(" ${user?.email ?? "Guest"}"),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.yellow,
        actions: [
          IconButton(onPressed: ()async{
           await firebaseAuth.signOut();

           Navigator.pushReplacement(
             context,
             MaterialPageRoute(builder: (context) => SignInPage()),
           );


          }, icon: Icon(Icons.logout_outlined))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.black26],
            ),
          ),
          child: Column(
            children: [
              StreamBuilder<QuerySnapshot>(
                stream: firebaseHelper.getUsers(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text("Error : ${snapshot.error}"));
                  }

                  final docs = snapshot.data!.docs;

                  if (docs.isEmpty) {
                    return const Center(child: Text("No users found"));
                  }

                  return Expanded(   // 👈 Yaha important
                    child: ListView.builder(
                      itemCount: docs.length,
                      itemBuilder: (context, index) {
                        final data = docs[index].data() as Map<String, dynamic>;
                        return ListTile(
                          leading: const Icon(Icons.person),
                          title: Text(data["title"]),
                          subtitle: Text(data["name"]),
                          trailing:Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  firebaseHelper.deleteUser(docs[index].id);  // 👈 function call
                                },
                              ),



                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  // edit bottomsheet open
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                                    ),
                                    builder: (context) {
                                      final TextEditingController titleController =
                                      TextEditingController(text: data["title"]);
                                      final TextEditingController nameController =
                                      TextEditingController(text: data["name"]);

                                      return Padding(
                                        padding: EdgeInsets.only(
                                          left: 16,
                                          right: 16,
                                          top: 16,
                                          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            TextField(
                                              controller: titleController,
                                              decoration: const InputDecoration(labelText: "Title"),
                                            ),
                                            const SizedBox(height: 12),
                                            TextField(
                                              controller: nameController,
                                              decoration: const InputDecoration(labelText: "Name"),
                                            ),
                                            const SizedBox(height: 20),
                                            ElevatedButton(
                                              onPressed: () async {
                                                if (titleController.text.isEmpty ||
                                                    nameController.text.isEmpty) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("⚠ Please fill all fields"),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                await docs[index].reference.update({
                                                  "title": titleController.text,
                                                  "name": nameController.text,
                                                });

                                                Navigator.pop(context); // bottomsheet band karo
                                              },
                                              child: const Text("Update"),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),













                            ],
                          )

                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: () {
        showModalBottomSheet(context: context, builder:(BuildContext  context) {

          return GestureDetector(
            onTap: () {
              // keyboard hide
              FocusScope.of(context).unfocus();
            },
            child: Container(
              padding: EdgeInsets.all(20),
              // width: MediaQuery.of(context).size.width,
              // height: MediaQuery.of(context).size.height ,

              decoration: BoxDecoration(
                // color: Colors.red,
                borderRadius: BorderRadius.circular(52),
                gradient: RadialGradient(colors: [Colors.cyan ,Colors.blueGrey])
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _titlecontroller,
                    decoration: InputDecoration(
                      labelText: "Title",                  // label text
                      hintText: "Enter your title",   // placeholder
                      prefixIcon: Icon(Icons.person),     // left side icon
                      border: OutlineInputBorder(         // box border
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(  // jab focus hoga
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
                      filled: true,                       // background color
                      fillColor: Colors.grey[200],
                    ),
                  ) ,
                  SizedBox(height: 25),
                  TextField(
                    controller: _nameController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "name",                  // label text
                      hintText: "Enter your name",   // placeholder
                      prefixIcon: Icon(Icons.person),     // left side icon
                      border: OutlineInputBorder(         // box border
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(  // jab focus hoga
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
                      filled: true,                       // background color
                      fillColor: Colors.grey[200],
                    ),
                  ),

                  SizedBox(height: 29,),
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,


                    children: [
                      Expanded(child: OutlinedButton(
                          onPressed: () async{


                          setState((){
                            titleError = null;
                            nameError = null;
                          });

                          bool hasError = false;
                          if (_titlecontroller.text.isEmpty) {
                            setState(() => titleError = "Title is required");
                            hasError = true;
                          }
                          if (_nameController.text.isEmpty) {
                            setState(() => nameError = "Name is required");
                            hasError = true;
                          }
                          if(hasError){

                            _showTopAlert(context);
                            return ;


                          }

                          if (!hasError) {
                            // ✅ dono filled hai to hi save karo
                            await firebaseHelper.addData(
                              _titlecontroller.text,
                              _nameController.text,
                            );
                            _titlecontroller.clear();
                            _nameController.clear();
                            Navigator.pop(context); // bottomsheet close
                          }







                      }, child: Text('Add'))),
                      SizedBox(width: 6,),
                      Expanded(
                          child: OutlinedButton(onPressed: (){
                        Navigator.pop(context);

                      }, child: Text('Cancel'))),

                    ],
                  )
                ],
              ),
            ),
          );

        });
      }, child: Icon(Icons.add),),


    );
  }
}
