import 'package:flutter/material.dart';
import 'models/note.dart';
import 'data/note_db.dart';

void main() {
  runApp(MaterialApp(home: HomePage()));
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Note> notes = [];

  final textController = TextEditingController();
  final fechaController = TextEditingController();
  final categoriaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    final data = await NotesDb.instance.readAll();
    setState(() => notes = data);
  }

  Future<void> saveNote() async {
    final note = Note(
      text: textController.text,
      fecha: fechaController.text,
      categoria: categoriaController.text,
    );
    await NotesDb.instance.create(note);
    textController.clear();
    fechaController.clear();
    categoriaController.clear();
    loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await NotesDb.instance.delete(id);
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notas CRUD')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: textController,
              decoration: InputDecoration(labelText: 'Texto'),
            ),
            TextField(
              controller: fechaController,
              decoration: InputDecoration(labelText: 'Fecha'),
            ),
            TextField(
              controller: categoriaController,
              decoration: InputDecoration(labelText: 'Categoría'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: saveNote,
              child: Text('Guardar Nota'),
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (_, i) {
                  final n = notes[i];
                  return ListTile(
                    title: Text(n.text),
                    subtitle: Text('Fecha: ${n.fecha} | Categoría: ${n.categoria}'),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => deleteNote(n.id!),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}