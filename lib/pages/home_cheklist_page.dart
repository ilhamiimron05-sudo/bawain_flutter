import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../repositories/note_repository.dart';
import '../services/notification_service.dart';
import 'add_new_note_page.dart';

class HomeCheklistPage extends StatefulWidget {
  const HomeCheklistPage({super.key});

  @override
  State<HomeCheklistPage> createState() => _HomeCheklistPageState();
}

class _HomeCheklistPageState extends State<HomeCheklistPage> {
  final NoteRepository repo = NoteRepository();

  int dayToInt(DayType day) => day.index + 1;

  DateTime nextSchedule(NoteModel note) {
    final now = DateTime.now();
    final parts = note.time.split(":");

    DateTime scheduled = DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );

    while (scheduled.weekday != dayToInt(note.day)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 7));
    }

    return scheduled;
  }

  Future<void> addNote() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddNewNotePage()),
    );

    if (result is NoteModel) {
      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

      repo.add(result);

      setState(() {});

      await NotificationService.schedule(
        id: id,
        title: result.title,
        body: "Jangan lupa checklist!",
        time: nextSchedule(result),
      );
    }
  }

  Future<void> editNote(int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddNewNotePage(note: repo.getAll()[index]),
      ),
    );

    if (result is NoteModel) {
      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

      await NotificationService.cancel(id);

      repo.update(index, result);

      setState(() {});

      await NotificationService.schedule(
        id: id,
        title: result.title,
        body: "Checklist diperbarui!",
        time: nextSchedule(result),
      );
    }
  }

  void deleteNote(int index) {
    repo.delete(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final notes = repo.getAll();

    return Scaffold(
      appBar: AppBar(title: const Text('Checklist Harian')),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];

          return ListTile(
            title: Text(note.title),
            subtitle: Text("${note.day.name} • ${note.time}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => editNote(index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => deleteNote(index),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
