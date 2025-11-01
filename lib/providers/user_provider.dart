import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _username = 'none';
  String _email = 'none@example.com';
  String _hobby = 'None';
  int _age = 0;
  String _origin = 'Unknown';
  String _description = '';

  String get username => _username;
  String get email => _email;
  String get hobby => _hobby;
  int get age => _age;
  String get origin => _origin;
  String get description => _description;

  void login(String name) {
    _username = name;
    _email = 'rafelsevasevcenko@gmail.com';
    _hobby = 'Drawing, Ngoding, Sleep.';
    _age = 21;
    _origin = 'Indonesia';
    _description = 'Ingin Menjadi Programer Handal Namun Enggan Ngoding';
    notifyListeners();
  }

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

  void logout() {
    _username = 'none';
    _email = 'none@example.com';
    _hobby = 'None';
    _age = 0;
    _origin = 'Unknown';
    _description = '';
    notifyListeners();
  }
}
