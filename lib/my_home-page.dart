import 'package:flutter/material.dart';

import 'DataBase/Local/db_helper.dart'; // make sure you save your DBHelper in this file



class NotesApp extends StatefulWidget {
  @override
  State<NotesApp> createState() => _NotesAppState();
}

class _NotesAppState extends State<NotesApp> {
  final DBHelper dbHelper = DBHelper.getInstances();
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  // Fetch all notes from database
  void fetchNotes() async {
    final data = await dbHelper.getAllNote();
    setState(() {
      notes = data;
    });
  }

  // Show dialog to add new note
  void _addNoteDialog() {
    String title = '';
    String description = '';

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Add Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Title'),
              onChanged: (value) => title = value,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Description'),
              onChanged: (value) => description = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (title.isNotEmpty && description.isNotEmpty) {
                await dbHelper.addNote(
                    newTitle: title, newDescription: description);
                Navigator.pop(context);
                fetchNotes();
              }
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SQLite Notes')),
      body: SafeArea(
        child: notes.isEmpty
            ? Center(child: Text('No notes yet. Tap + to add one!'))
            : ListView.builder(
          padding: EdgeInsets.all(8),
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];
            return Card(
              color: Colors.blue.shade50,
              margin: EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                title: Text(
                  note['title'] ?? '',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900),
                ),
                subtitle: Text(note['description'] ?? ''),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNoteDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}
