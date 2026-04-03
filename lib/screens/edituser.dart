import 'package:crud_practice/routes/app_routes.dart';
import 'package:crud_practice/screens/widgets/appbar.dart';
import 'package:crud_practice/screens/widgets/text_field.dart';
import 'package:crud_practice/services/api_service.dart';
import 'package:flutter/material.dart';

class EditUserScreen extends StatefulWidget {
  const EditUserScreen({super.key});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  late int studentId;

  TextEditingController stdName = TextEditingController();
  TextEditingController stdAge = TextEditingController();
  TextEditingController stdClass = TextEditingController();
  TextEditingController stdSection = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();


    studentId = ModalRoute.of(context)!.settings.arguments as int;

    fetchStudentData();
  }

  Future<void> fetchStudentData() async {
    final data = await ApiService.getStudentById(studentId);

    setState(() {
      stdName.text = data['name'];
      stdAge.text = data['age'];
      stdClass.text = data['class'];
      stdSection.text = data['section'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar("Edit User"),
      body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade300, width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "Update Form",
                    style: TextStyle(
                      color: Colors.blue.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    spacing: 20,
                    children: [
                      MyTextField(
                        label: "Student name",
                        hint: "Enter your name",
                        icon: Icons.person,
                        controller: stdName,
                      ),
                      MyTextField(
                        label: "Age",
                        hint: "Enter your age",
                        icon: Icons.cake,
                        controller: stdAge,
                      ),
                      MyTextField(
                        label: "Class",
                        hint: "Enter class",
                        icon: Icons.class_,
                        controller: stdClass,
                      ),
                      MyTextField(
                        label: "Section",
                        hint: "Enter section",
                        icon: Icons.safety_divider,
                        controller: stdSection,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (stdName.text.isEmpty ||
                                stdAge.text.isEmpty ||
                                stdClass.text.isEmpty ||
                                stdSection.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please fill all fields"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            var result = await ApiService.updateStudent(
                              id: studentId,
                              name: stdName.text,
                              age: stdAge.text,
                              stdClass: stdClass.text,
                              section: stdSection.text,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(result['message']),
                                backgroundColor: (result['status'] == 'success')
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            );

                            if (result['status'] == 'success') {
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade800,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text(
                            "Update",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.home);
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.blue.shade800, width: 1.5),
                          ),
                          child: Text(
                            "View Students",
                            style: TextStyle(
                              color: Colors.blue.shade800,
                              fontWeight: FontWeight.w600,
                            ),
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
