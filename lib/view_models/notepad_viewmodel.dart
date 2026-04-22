import 'package:flutter/material.dart';
import 'package:notepad_app/models/notemodel.dart';

class NotepadViewmodel extends ChangeNotifier {
  final List<Notepad> notebook = [];
  final TextEditingController titlecontroller = TextEditingController();
  final TextEditingController descriptioncontroller = TextEditingController();
  bool isEdit = false;
  int? editingIndex = -1;

  void checkbox(int index, bool? val) {
    notebook[index].isChecked = val ?? false;
    notifyListeners();
  }

  void addnote() {
    if (titlecontroller.text.isEmpty) return;
    notebook.add(
      Notepad(
        title: titlecontroller.text,
        description: descriptioncontroller.text,
      ),
    );
    titlecontroller.clear();
    descriptioncontroller.clear();

    notifyListeners();
  }

  void deleteNote(int index) {
    notebook.removeAt(index);
    notifyListeners();
  }

  void editNote(int index) {
    editingIndex = index;
    isEdit = true;

    titlecontroller.text = notebook[index].title;
    descriptioncontroller.text = notebook[index].description;

    notifyListeners();
  }

  void updateNote(int index) {
    notebook[index].title = titlecontroller.text;

    notebook[index].description = descriptioncontroller.text;
    isEdit = false;
    editingIndex = -1;

    titlecontroller.clear();
    descriptioncontroller.clear();
    notifyListeners();
  }
}
