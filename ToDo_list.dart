import 'package:flutter/material.dart';
import '../service/http_service.dart';   // import service
import '../models/ToDo.dart';            // import model
import 'movie_detail.dart';              // import halaman detail

class ToDoList extends StatefulWidget {
  @override
  _ToDoListState createState() => _ToDoListState();
}

class _ToDoListState extends State<ToDoList> {
  int toDoCount = 0;          // jumlah item todo
  late List Movies;           // list untuk simpan data todo
  late HttpService service;   // instance dari HttpService

  // initialize() dipanggil untuk ambil data dari API
  Future initialize() async {
    Movies = [];                                  // kosongkan dulu
    Movies = await service.getPopularMovies();    // ambil data dari API
    print(Movies);
    setState(() {
      // Update state supaya UI ikut berubah
      toDoCount = Movies.length;
      Movies = Movies;
    });
  }

  @override
  void initState() {
    service = HttpService();   // buat instance HttpService
    initialize();              // panggil initialize saat widget pertama dibuat
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Anjay Mabar"), 
        backgroundColor: Colors.blue,  // judul app bar
      ),
      // ListView.builder: membuat list secara efisien (hanya render item yang terlihat)
      body: ListView.builder(
        itemCount: (toDoCount == 0) ? 0 : toDoCount,
        itemBuilder: (context, int position) {
          return Card(
            color: Colors.white,
            elevation: 2.0,   // bayanganya
            child: ListTile(
              title: Text(Movies[position].id.toString()),
              // Tampilkan title todo sebagai subtitle
              subtitle: Text('P = ' + Movies[position].title),
              // Event ketika item di-tap → pindah ke halaman detail
               trailing: Icon(
                  Movies[position].completed == true
                     ? Icons.check_circle
                     : Icons.radio_button_unchecked,
                  color: Movies[position].completed == true
                     ? Colors.green
                     : Colors.grey,
                  ),

              onTap: () {
                MaterialPageRoute route = MaterialPageRoute(
                  builder: (_) => MovieDetail(Movies[position]),
                );
                Navigator.push(context, route);
              },
            ),
          );
        }
      ),
    );
  }
}