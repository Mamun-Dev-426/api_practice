import 'package:api_practice/Authentication/sign_in.dart';
import 'package:flutter/material.dart';

import '../../Re-useable/task_card.dart';
import 'new_task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 65,
        centerTitle: true,
        title: Text(
          "My Tasks",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignIn()));}, icon: Icon(Icons.logout_outlined,size: 25,))
        ],
      ),
      backgroundColor: Color(0xffEAF7EF),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17,vertical: 17),
          child:
          Column(
            children: [
              TaskCard(
                title: "Learn Flutter Widget",
                title2: 'Practice Row, Column, Container \nand ListView.',
              ),
              SizedBox(height: 12,),
              TaskCard(
                title: "Learn Flutter Widget",
                title2: 'Practice Row, Column, Container \nand ListView.',
              ),
              SizedBox(height: 12,),
              TaskCard(
                title: "Learn Flutter Widget",
                title2: 'Practice Row, Column, Container \nand ListView.',
              ),
              SizedBox(height: 12,),
              TaskCard(
                title: "Learn Flutter Widget",
                title2: 'Practice Row, Column, Container \nand ListView.',
              ),
              SizedBox(height: 12,),
              TaskCard(
                title: "Learn Flutter Widget",
                title2: 'Practice Row, Column, Container \nand ListView.',
              ),
              SizedBox(height: 12,),
              TaskCard(
                title: "Learn Flutter Widget",
                title2: 'Practice Row, Column, Container \nand ListView.',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined),label: "Home",),
        BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search",),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline),label: "Account",),
        BottomNavigationBarItem(icon: Icon(Icons.settings_outlined),label: "Setting",)
      ]
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xffDEE0FF),

        icon: Icon(
          Icons.add_box_rounded,
          size: 25,
          color: Colors.black,
        ),

        label: Text(
          "Add Task",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>NewTask()));},
      ),
    );
  }
}
