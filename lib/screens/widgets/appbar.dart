import 'package:flutter/material.dart';

AppBar appBar(String title) {
  return AppBar(
    title: Text(title),
    titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,color: Colors.white),
    centerTitle: true,
    elevation: 2,
    backgroundColor: Colors.blue.shade800,
  );
}