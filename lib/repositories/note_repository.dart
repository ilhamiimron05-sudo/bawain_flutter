import '../models/note_model.dart';

class NoteRepository {
  final List<NoteModel> _notes = [];

  List<NoteModel> getAll() => _notes;

  void add(NoteModel note) {
    _notes.add(note);
  }

  void update(int index, NoteModel note) {
    _notes[index] = note;
  }

  void delete(int index) {
    _notes.removeAt(index);
  }
}