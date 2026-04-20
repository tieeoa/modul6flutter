import 'dart:convert';               
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/ToDo.dart';        

class HttpService {
  // URL api yg kita pakek
  final String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  // Function async untuk ambil data dari server
  Future<List> getPopularMovies() async {
    final String uri = baseUrl;

    // Kirim GET request ke server
    http.Response result = await http.get(Uri.parse(uri));

    if (result.statusCode == HttpStatus.ok) {
      final jsonResponse = jsonDecode(result.body);

      List movies = jsonResponse.map((i) => ToDo.fromJson(i)).toList();
      return movies;
    } else {
      // Jika gagal, print error dan return list kosong
      print("Fail");
      return List.empty();
    }
  }
}