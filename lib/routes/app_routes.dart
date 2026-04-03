import 'package:crud_practice/screens/adduser.dart';
import 'package:crud_practice/screens/listuser.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const home = '/';
  static const addUser = '/add-user';
  static const editUser = '/edit-user';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => ListUserScreen(),
    addUser: (context) => AddUserScreen(),
  };
}