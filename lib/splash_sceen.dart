import 'dart:async';
import 'package:flutter/material.dart';
import 'auth/google_login.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    //  5 seconds delay
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => GoogleLogin()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 130,
              child: Image.network("https://picsum.photos/200",),
            ),

            SizedBox(height: 30),
            CircularProgressIndicator(
              color: Color(0xff6330C6),
              strokeWidth: 3,
            )

          ],
        ),
      ),

    );
  }
}