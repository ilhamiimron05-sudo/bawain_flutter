enum DayType { senin, selasa, rabu, kamis, jumat, sabtu, minggu }

class NoteItem {
  String text;
  bool isDone;

  NoteItem({
    required this.text,
    this.isDone = false,
  });
}

class NoteModel {
  String title;
  String time;
  DayType day;
  List<NoteItem> items;

  NoteModel({
    required this.title,
    required this.time,
    required this.day,
    required this.items,
  });
}