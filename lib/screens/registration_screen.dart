import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';

import 'home_screen.dart';
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool _isPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.center,
                child: Lottie.asset(
                  'assets/animations/lottie2.json',
                  height: 250,
                  width: 200,
                ),
              ),
            ),
            Text(
              'Sign UP',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 40,
                color: Colors.brown,
              ),
            ),
            Text(
              'Use proper information',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.brown[900],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 5),
              child: TextFormField(
                onChanged: (text) {setState(() {});},
                controller: nameController,
                decoration: InputDecoration(
                  hintText: 'Name',
                  hintStyle: TextStyle(color: Colors.brown.shade600),
                  prefixIcon: Icon(Icons.person, color: Colors.brown.shade700),
                  suffixIcon: nameController.text.isEmpty
                      ? null
                      : IconButton(
                    onPressed: () {
                      setState(() {
                        nameController.clear();
                      });
                    },
                    icon: Icon(
                      Icons.clear,
                      color: Colors.brown.shade600,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.brown.shade600,
                    ),
                  ),
                ),
                keyboardType: TextInputType.name,
                autofillHints: [AutofillHints.name],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 5),
              child: TextFormField(
                onChanged: (text) {setState(() {});},
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(color: Colors.brown.shade600),
                  prefixIcon: Icon(Icons.email, color: Colors.brown.shade700),
                  suffixIcon: emailController.text.isEmpty
                      ? null
                      : IconButton(
                    onPressed: () {
                      setState(() {
                        emailController.clear();
                      });
                    },
                    icon: Icon(
                      Icons.clear,
                      color: Colors.brown.shade600,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.brown.shade600,
                    ),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                autofillHints: [AutofillHints.email],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 5),
              child: TextFormField(
                onChanged: (text) {setState(() {});},
                controller: passwordController,
                obscureText: _isPasswordVisible,
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Colors.brown.shade600),
                  prefixIcon: Icon(Icons.password, color: Colors.brown.shade700),
                  suffixIcon: passwordController.text.isEmpty
                      ? null
                      : IconButton(
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _isPasswordVisible == true ? Icons.visibility : Icons.visibility_off,
                      color: Colors.brown.shade600,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      width: 2,
                      color: Colors.brown.shade600,
                    ),
                  ),
                ),
                keyboardType: TextInputType.visiblePassword,
                autofillHints: [AutofillHints.newPassword],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: (){
                  if(nameController.text.isNotEmpty && emailController.text.isNotEmpty && passwordController.text.isNotEmpty){
                    final name = nameController.text;
                    final email = emailController.text;
                    final password = passwordController.text;
                    FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password).then((value){
                      if(value != null){
                        final user = value.user;
                        final uid = user!.uid;
                        storeUser(uid);
                      }
                    }).catchError((e){
                      Fluttertoast.showToast(msg: '$e',backgroundColor: Colors.red);
                    });
                  }else{
                    Fluttertoast.showToast(msg: 'Fill all information!',backgroundColor: Colors.orange);
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  height: 50,
                  width: MediaQuery.of(context).size.width*0.9,
                  decoration: BoxDecoration(
                      color: Colors.brown.shade800,
                      borderRadius: BorderRadius.circular(10),
                      border: Border(left: BorderSide(color: Colors.brown.shade900,width: 3),bottom:  BorderSide(color: Colors.brown.shade900,width: 3)),
                      boxShadow: [BoxShadow(color: Colors.black45,spreadRadius: 1,blurRadius: 2,offset: Offset(-2, 4))]
                  ),
                  child: Text('Register',style: TextStyle(color: Colors.brown.shade300,fontWeight: FontWeight.bold,fontSize: 21),),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account?',style: TextStyle(color: Colors.brown.shade400,fontWeight: FontWeight.w400),),
                GestureDetector(
                  onTap: (){Navigator.pop(context);},
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text('LogIn',style: TextStyle(color: Colors.brown.shade900,fontWeight: FontWeight.bold),),
                  ),
                )
              ],
            ),
            SizedBox(height: 70,)
          ],
        ),
      ),
    );
  }

  void storeUser(String uid){
    Map <String,dynamic> userData = {
      'name' : nameController.text,
      'email' : emailController.text,
      'password' : passwordController.text,
      'uid' : uid,
    };

    FirebaseFirestore.instance.collection('user').doc(uid).set(userData).then((value){
      Fluttertoast.showToast(msg: 'Successfully Registered and Stored!',backgroundColor: Colors.pink);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    }).catchError((e){
      Fluttertoast.showToast(msg: '$e',backgroundColor: Colors.red);
      print(e);
    });
  }

}
