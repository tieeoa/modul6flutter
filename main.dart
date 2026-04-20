import 'package:flutter/material.dart';
import 'pages/ToDo_list.dart';   // import halaman list

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'modul6 hahayuk',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

//mengarahkan ke todolist
class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ToDoList();   // langsung tampilkan halaman ToDoList
  }
}