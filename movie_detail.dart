import 'package:flutter/material.dart';
import '../models/ToDo.dart';

class MovieDetail extends StatelessWidget {
  final ToDo todo;
  MovieDetail(this.todo);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Todo"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [

                // ID
                Row(
                  children: [
                    Icon(Icons.tag, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('ID: ${todo.id}',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                Divider(),

                // User ID
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('User ID: ${todo.userId}',
                        style: TextStyle(fontSize: 16)),
                  ],
                ),
                Divider(),

                // Title
                Row(
                  children: [
                    Icon(Icons.notes, color: Colors.blue),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text('${todo.title}',
                          style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
                Divider(),

                // Status
                Row(
                  children: [
                    Text(
                      'Status: ',
                       style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    SizedBox(width: 8),
                    Text(
                      todo.completed == true
                          ? 'Sudah Selesai'
                          : 'Belum Selesai',
                      style: TextStyle(
                        fontSize: 16,
                        color: todo.completed == true
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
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