import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _username = 'Rafel Seva Sevcenko';
  String _email = 'rafelsevasevcenko@gmail.com';
  String _hobby = 'Menggambar, Ngoding';
  int _age = 21;
  String _origin = 'Sidoarjo';
  String _description = 'Ingin Menjadi Programer Handal Namun Enggan Ngoding';

  String get username => _username;
  String get email => _email;
  String get hobby => _hobby;
  int get age => _age;
  String get origin => _origin;
  String get description => _description;

  void updateProfile(
    String name,
    String email,
    String hobby,
    int age,
    String origin,
    String description,
  ) {
    _username = name;
    _email = email;
    _hobby = hobby;
    _age = age;
    _origin = origin;
    _description = description;
    notifyListeners();
  }
}
