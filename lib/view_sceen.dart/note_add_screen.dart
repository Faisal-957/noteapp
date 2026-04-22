import 'package:flutter/material.dart';
import 'package:notepad_app/view_sceen.dart/viewnotepad.dart';
import 'package:notepad_app/view_models/notepad_viewmodel.dart';
import 'package:provider/provider.dart';

class Notehome extends StatelessWidget {
  const Notehome({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotepadViewmodel>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            "My Notes",
            style: TextStyle(
              color: Colors.black,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          centerTitle: true,
        ),

        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: value.notebook.length,
                itemBuilder: (context, index) {
                  final note = value.notebook[index];

                  return GestureDetector(
                    onTap: () {
                      value.editNote(index);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NotepadScreen(),
                        ),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        tileColor: Colors.white,
                        title: Text(
                          note.title,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        leading: Checkbox(
                          activeColor: Colors.black,
                          value: note.isChecked,
                          onChanged: (val) {
                            value.checkbox(index, val);
                          },
                        ),

                        subtitle: Text(
                          note.description,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.normal,
                          ),
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.black,
                                size: 24,
                              ),
                              onPressed: () {
                                value.deleteNote(index);
                              },
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.black,
                                size: 24,
                              ),
                              onPressed: () {
                                value.editNote(index);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => NotepadScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        floatingActionButton: SizedBox(
          height: 100,
          width: 70,
          child: FloatingActionButton(
            shape: CircleBorder(),
            backgroundColor: Colors.blueAccent,
            onPressed: () {
              value.addnote();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotepadScreen()),
              );
            },
            child: const Icon(Icons.add, color: Colors.white, size: 40),
          ),
        ),
      ),
    );
  }
}
