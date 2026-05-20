import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../view/firebase_screen.dart';


class GoogleLogin extends StatefulWidget {
  const GoogleLogin({super.key});

  @override
  State<GoogleLogin> createState() => _GoogleLoginState();
}

class _GoogleLoginState extends State<GoogleLogin> {

  bool isLoading = false;

  Future signInWithGoogle() async {
    try {
      setState(() {
        isLoading = true;
      });

      // SELECT GOOGLE ACCOUNT
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      // CANCEL LOGIN
      if(googleUser == null){
        setState(() {
          isLoading = false;
        });

        return;
      }

      // GET AUTH DETAILS  (authentication tokens)
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // CREATE CREDENTIAL (Google tokens ko: firebase credentails mai convert krta hai )
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken, // Ye verified Google user hai.
      );

      // FIREBASE LOGIN RESPONSE
      UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential,);

      // SUCCESS MESSAGE
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Success",),
        ),
      );

      print(userCredential.user!.displayName);
      print(userCredential.user!.email);

      setState(() {
        isLoading = false;
      });

      // NAVIGATE NEXT SCREEN
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FirebaseScreen(),),
      );

    }

    catch(e){
      setState(() {
        isLoading = false;
      });
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed",),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Google Authentication",),
      ),

      body: Center(
        child: isLoading
            ? CircularProgressIndicator() : ElevatedButton.icon(
          onPressed: (){
            signInWithGoogle();
          },

          icon: Icon(Icons.login),
          label: Text("Login with Google",),
        ),
      ),
    );
  }
}