import 'package:crud_practice/routes/app_routes.dart';
import 'package:crud_practice/screens/widgets/appbar.dart';
import 'package:crud_practice/services/api_service.dart';
import 'package:flutter/material.dart';

class ListUserScreen extends StatefulWidget {
  const ListUserScreen({super.key});

  @override
  State<ListUserScreen> createState() => _ListUserScreenState();
}

class _ListUserScreenState extends State<ListUserScreen> {
  List<dynamic> students = [];

  @override
  void initState() {
    super.initState();
    getStudents();
  }

  Future<void> getStudents() async {
    final data = await ApiService.getstudents();
    setState(() {
      students = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar("All Users"),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index){
            final student = students[index];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.shade800,
                  child: Text(
                    student['name'][0].toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(student["name"]),
                subtitle: Text("Age: ${student['age']} | Class: ${student['class']} (${student['section']})"),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.editUser,
                    arguments: student['id'],
                  );
                },
              ),
            );
          }),
      ),
    );
  }
}
