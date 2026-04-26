import 'package:flutter/material.dart';
import '../models/note_model.dart';

class AddNewNotePage extends StatefulWidget {
  final NoteModel? note;

  const AddNewNotePage({super.key, this.note});

  @override
  State<AddNewNotePage> createState() => _AddNewNotePageState();
}

class _AddNewNotePageState extends State<AddNewNotePage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController itemController = TextEditingController();

  List<NoteItem> items = [];
  DayType selectedDay = DayType.senin;

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      titleController.text = widget.note!.title;
      timeController.text = widget.note!.time;
      items = List.from(widget.note!.items);
      selectedDay = widget.note!.day;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    timeController.dispose();
    itemController.dispose();
    super.dispose();
  }

  // 🔥 TIME PICKER
  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final formatted =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";

      setState(() {
        timeController.text = formatted;
      });
    }
  }

  void addItem() {
    if (itemController.text.trim().isNotEmpty) {
      setState(() {
        items.add(NoteItem(text: itemController.text.trim()));
        itemController.clear();
      });
    }
  }

  void removeItem(int index) {
    setState(() => items.removeAt(index));
  }

  void saveNote() {
    if (titleController.text.trim().isEmpty ||
        timeController.text.trim().isEmpty ||
        items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Isi semua data dulu!")),
      );
      return;
    }

    final newNote = NoteModel(
      title: titleController.text.trim(),
      time: timeController.text.trim(),
      day: selectedDay,
      items: items,
    );

    Navigator.pop(context, newNote);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Tambah Catatan"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [

                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: "Judul",
                        prefixIcon: Icon(Icons.title),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<DayType>(
                      initialValue: selectedDay,
                      decoration: const InputDecoration(
                        labelText: "Hari",
                        prefixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                      items: DayType.values.map((day) {
                        return DropdownMenuItem(
                          value: day,
                          child: Text(day.name.toUpperCase()),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => selectedDay = value);
                        }
                      },
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: timeController,
                      readOnly: true,
                      onTap: pickTime,
                      decoration: const InputDecoration(
                        labelText: "Pilih Jam",
                        prefixIcon: Icon(Icons.access_time),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: itemController,
                    decoration: const InputDecoration(
                      labelText: "Tambah item",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: addItem,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: const Text("Tambah"),
                )
              ],
            ),

            const SizedBox(height: 16),

            Expanded(
              child: items.isEmpty
                  ? const Center(child: Text("Belum ada item"))
                  : ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Checkbox(
                        value: items[index].isDone,
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              items[index].isDone = val;
                            });
                          }
                        },
                      ),
                      title: Text(items[index].text),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete,
                            color: Colors.red),
                        onPressed: () => removeItem(index),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: saveNote,
                icon: const Icon(Icons.save),
                label: const Text(
                  "Simpan",
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}