import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/task_model.dart';

class TaskApi {

  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  Future<List<TaskModel>> getTasks() async {

    final response = await http.get(
      Uri.parse('$baseUrl/todos?_limit=20'),
    );

    if (response.statusCode == 200) {

      final List data = jsonDecode(response.body);

      return data.map((item) {
        return TaskModel.fromJson(item);
      }).toList();

    } else {
      throw Exception('Failed to load tasks');
    }
  }
}
