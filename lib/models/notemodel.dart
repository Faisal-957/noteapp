class Notepad {
  String title;
  String description;
  bool isChecked;

  Notepad({
    required this.title,
    required this.description,
    this.isChecked = false,
  });
}
