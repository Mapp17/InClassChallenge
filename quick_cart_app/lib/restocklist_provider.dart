import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class restocklistProvider extends ChangeNotifier{
  final List<Map<String,String>> _restockedlist = [
    {"name": "Rosemary", "categorie": "Spice ",},
    {"name": "Doritos", "categorie": "Snack ",},
    {"name": "Rajah ", "categorie": "Spice ",},
    {"name": "Beef", "categorie": "Canned goods ",},
    {"name": "Pasta", "categorie": "Dried good ",}
  ];

  List<Map<String,String>> get restockedlist => _restockedlist;

  int get restockCount => _restockedlist.length;


  void addItem(Map<String,String> restockeditems){
    _restockedlist.add(restockeditems);
    notifyListeners();
  }

  void removeItem(int id){
    _restockedlist.removeAt(id);
    notifyListeners();
  }

}