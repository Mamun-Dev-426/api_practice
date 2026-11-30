import 'package:api_practice/Authentication/sign_in.dart';
import 'package:flutter/material.dart';
import '../Re-useable/elevated_button.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEAF7EF),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 50, left: 15, right: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.mark_email_read_outlined,
                  size: 50,
                  color: Colors.black,
                ),
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Verify Email",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),

            Text(
              "Enter the 4-digit code we sent\n"
              "to your email address",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                otpBox(),
                SizedBox(width: 15),
                otpBox(),
                SizedBox(width: 15),
                otpBox(),
                SizedBox(width: 15),
                otpBox(),
              ],
            ),

            SizedBox(height: 20),

            CustomButton(
              text: "Verify",
              style: TextStyle(color: Colors.white, fontSize: 15),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignIn()),
                );
              },
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Didn't Get Any Code?",
                  style: TextStyle(fontSize: 15, color: Colors.black),
                ),

                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Resend",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget otpBox() {
    return Container(
      height: 50,
      width: 45,
      child: TextField(
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: Colors.white,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.black, width: 1.5),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.green, width: 2),
          ),
        ),
      ),
    );
  }
}
