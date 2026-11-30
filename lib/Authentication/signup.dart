import 'package:api_practice/Authentication/sign_in.dart';
import 'package:api_practice/Authentication/verify_email.dart';
import 'package:api_practice/Re-useable/textfeild_widget.dart';
import 'package:flutter/material.dart';

import '../Re-useable/elevated_button.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEAF7EF),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.only(top: 60, left: 15, right: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 50,
                    child: Icon(
                      Icons.person_outline,
                      size: 50,
                      color: Colors.black,
                    ),
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Create Account",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 5),

                Text("Sign up to start managing your tasks"),

                SizedBox(height: 15),

                CustomTextField(
                  hintText: "First Name",
                  controller: firstNameController,
                ),
                SizedBox(height: 12),
                CustomTextField(hintText: "Email", controller: emailcontroller),
                SizedBox(height: 12),
                CustomTextField(
                  hintText: "Password",
                  controller: passwordcontroller,
                  obscureText: true,
                ),
                SizedBox(height: 12),
                CustomTextField(
                  hintText: "Confirm Password",
                  controller: confirmpasswordcontroller,
                  obscureText: true,
                ),

                SizedBox(height: 20),

                CustomButton(
                  text: "Sign Up",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                  onPressed: () {
                    if (firstNameController.text.isEmpty ||
                        emailcontroller.text.isEmpty ||
                        passwordcontroller.text.isEmpty ||
                        confirmpasswordcontroller.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please fill up all fields!"),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 1),
                        ),
                      );
                    } else if (passwordcontroller.text !=
                        confirmpasswordcontroller.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Password does not match!"),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => VerifyEmail()),
                      );
                    }
                  },
                ),
                SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 16),
                    ),
                    TextButton(
                      onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>SignIn()));},
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
