import 'package:flutter/material.dart';
import '../model/counter_model.dart';

class CounterViewModel extends ChangeNotifier {
  CounterModel _counter = CounterModel(0);
  bool _isDarkTheme = false;

  int get count => _counter.count;
  bool get isDarkTheme => _isDarkTheme;

  void increment() {
    _counter = _counter.increment();
    notifyListeners();
  }

  void decrement() {
    _counter = _counter.decrement();
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkTheme = !_isDarkTheme;
    notifyListeners();
  }
}
