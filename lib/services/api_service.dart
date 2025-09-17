import 'dart:convert';

import '../models/user.dart';
import 'package:http/http.dart' as http;

class APIService {
  Future<List<User>> fetchUsersData() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/users');

    final response = await http.get(url);

    print('thissss ${response.statusCode}');
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception('failed to load users data');
    }
  }

  Future<void> createUser() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
    final response =await http.post(
      url,
      headers: {"Content-Type": "application/json; charset=UTF-8",},
      body: jsonEncode({
        "title": "foo",
        "body": "bar",
        "userId": 1,
      }),

    );
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      print("User created: $data");
    } else {
      print("Failed: ${response.statusCode}");
    }
  }
}
