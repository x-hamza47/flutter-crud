import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost/flutter_api";
  // Insert API
  static Future<Map<String, dynamic>> addStudent({
    required String name,
    required String age,
    required String stdClass,
    required String section,
  }) async {
    final uri = Uri.parse('$baseUrl/create.php');

    final response = await http.post(uri, body: {
      'name' : name,
      'age' : age,
      'class' : stdClass,
      'section' : section,
    });

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return {"status": "error", "message": "Server error: ${response.statusCode}"};
    }
  }

//   Get Api

  static Future<List<dynamic>> getstudents() async {
    final uri = Uri.parse('$baseUrl/read.php');
    
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['status'] == 'success') {
        return data["data"];
      } else {
        return [];
      }
    } else {
      return [];
    }
  }
  // Get by id
  static Future<Map<String, dynamic>> getStudentById(int id) async {
    final response = await http.post(
      Uri.parse('$baseUrl/get_student.php'),
      body: {'id': id.toString()},
    );

    return jsonDecode(response.body);
  }
  // Update
  static Future<Map<String, dynamic>> updateStudent({
    required int id,
    required String name,
    required String age,
    required String stdClass,
    required String section,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/update.php'),
      body: {
        'id': id.toString(),
        'name': name,
        'age': age,
        'class': stdClass,
        'section': section,
      },
    );

    return jsonDecode(response.body);
  }
  // Delete
  static Future<Map<String, dynamic>> deleteStudent(int id) async {
    final response = await http.post(
      Uri.parse('$baseUrl/delete_student.php'),
      body: {'id': id.toString()},
    );

    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> searchStudents(String query) async {
    final uri = Uri.parse('$baseUrl/search.php?query=$query');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['status'] == 'success') {
        return data['data'];
      } else {
        return [];
      }
    } else {
      return [];
    }
  }
}
