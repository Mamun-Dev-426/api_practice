
import 'package:flutter/material.dart';
import 'package:api_practice/Authentication/sign_in.dart';
import 'package:api_practice/Model/task_model.dart';

import '../../Network/task_api.dart';
import '../../Re-useable/task_card.dart';
import 'new_task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {

  final taskApi = TaskApi();

  late Future<List<TaskModel>> taskFuture;

  @override
  void initState() {
    super.initState();

    taskFuture = taskApi.getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 65,
        centerTitle: true,
        title: const Text(
          "My Tasks",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => SignIn(),
                ),
              );
            },
            icon: const Icon(
              Icons.logout_outlined,
              size: 25,
            ),
          ),
        ],
      ),

      backgroundColor: const Color(0xffEAF7EF),

      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 17,
        ),

        child: FutureBuilder<List<TaskModel>>(
          future: taskFuture,

          builder: (context, snapshot) {

            // Loading
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return Column(
                children: [
                  const Center(
                    child: CircularProgressIndicator(color: Colors.black,),
                    ),
                   SizedBox(height: 10),
                   Text(
                    "Loading...",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              );
            }

            // Error
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("Something went wrong!"),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          taskFuture = taskApi.getTasks();
                        });
                      },
                      child: const Text("Try Again"),
                    ),
                  ],
                ),
              );
            }

            // No Data
            final tasks = snapshot.data ?? [];

            if (tasks.isEmpty) {
              return const Center(
                child: Text("No Tasks Found"),
              );
            }

            // Show API Data
            return ListView.separated(
              itemCount: tasks.length,

              separatorBuilder: (context, index) {
                return SizedBox(height: 12);
              },

              itemBuilder: (context, index) {

                final task = tasks[index];

                return TaskCard(
                  title: task.title,
                  title2: task.completed
                      ? "Status: Completed"
                      : "Status: Pending",
                );
              },
            );
          },
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Account",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Setting",
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xffDEE0FF),

        icon: const Icon(
          Icons.add_box_rounded,
          size: 25,
          color: Colors.black,
        ),

        label: const Text(
          "Add Task",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewTask(),
            ),
          );
        },
      ),
    );
  }
}
