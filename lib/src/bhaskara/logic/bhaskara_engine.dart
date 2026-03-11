import 'dart:math';
import 'package:flutter/foundation.dart';

class BhaskaraEngine extends ChangeNotifier {
  double? _a;
  double? _b;
  double? _c;

  String? _deltaResult;
  String? _x1Result;
  String? _x2Result;
  String? _errorMessage;

  String? get deltaResult => _deltaResult;
  String? get x1Result => _x1Result;
  String? get x2Result => _x2Result;
  String? get errorMessage => _errorMessage;

  void setA(String value) {
    _a = double.tryParse(value);
    _calculate();
  }

  void setB(String value) {
    _b = double.tryParse(value);
    _calculate();
  }

  void setC(String value) {
    _c = double.tryParse(value);
    _calculate();
  }

  void _calculate() {
    _clearResults();

    if (_a == null || _b == null || _c == null) {
      if (_a != null || _b != null || _c != null) {
          // Just clear the results, user hasn't finished typing
      }
      notifyListeners();
      return;
    }

    if (_a == 0) {
      _errorMessage = 'O valor de "a" não pode ser zero em uma equação do 2º grau.';
      notifyListeners();
      return;
    }

    double delta = (_b! * _b!) - (4 * _a! * _c!);
    _deltaResult = delta.toStringAsFixed(2);

    if (delta < 0) {
      _errorMessage = 'Delta negativo (Δ = $_deltaResult). A equação não possui raízes reais.';
      notifyListeners();
      return;
    }

    double x1 = (-_b! + sqrt(delta)) / (2 * _a!);
    double x2 = (-_b! - sqrt(delta)) / (2 * _a!);

    _x1Result = x1.toStringAsFixed(2);
    _x2Result = x2.toStringAsFixed(2);

    notifyListeners();
  }

  void _clearResults() {
    _deltaResult = null;
    _x1Result = null;
    _x2Result = null;
    _errorMessage = null;
  }
}
