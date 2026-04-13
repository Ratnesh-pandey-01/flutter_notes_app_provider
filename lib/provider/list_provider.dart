import 'package:flutter/material.dart';

class ListProvider extends ChangeNotifier {
  List items = [];

  void addItem(String title, String desc) {
    items.add({"title": title, "desc": desc});
    notifyListeners();
  }

  void deleteItem(int index) {
    items.removeAt(index);
    notifyListeners();
  }
}
