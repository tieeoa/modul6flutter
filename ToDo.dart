class ToDo {
  int? userId;   // ID user pemilik todo
  int? id;       // ID todo itu sendiri
  String? title; // judul/isi todo
  bool? completed; // sudah selesai atau belum

  ToDo(this.userId, this.id, this.title, this.completed);

  ToDo.fromJson(Map<String, dynamic> parsedJson) {
    this.id        = parsedJson['id'];
    this.title     = parsedJson['title'];
    this.userId    = parsedJson['userId'];
    this.completed = parsedJson['completed'];
  }
}