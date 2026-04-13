import 'dart:async';

import 'package:flutter/material.dart';

class SplashViewModel extends ChangeNotifier {
  bool _isReady = false;

  bool get isReady => _isReady;

  void startCountdown() {
    Future<void>.delayed(const Duration(milliseconds: 2200), () {
      _isReady = true;
      notifyListeners();
    });
  }
}
