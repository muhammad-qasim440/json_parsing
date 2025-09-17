import 'package:flutter/material.dart';
import 'package:json_parsing/models/user.dart';
import 'package:json_parsing/services/api_service.dart';

class ApiProvider extends ChangeNotifier{
  late List<User> users=[];
  final apiService=APIService();

  void loadUsers() async{
    final data= await  apiService.fetchUsersData();
    users=data;
    notifyListeners();
  }

 void createUser() async{
    await apiService.createUser();
    loadUsers();
 }
}