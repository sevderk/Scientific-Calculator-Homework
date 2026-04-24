import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:math_expressions/math_expressions.dart';

/// CalculatorController
///
/// All business logic lives here. The UI never manipulates expression strings
/// directly – it only calls [onButtonPressed] and [toggleDegRad] and reads the
/// three public getters.
class CalculatorController extends ChangeNotifier {
  String _expression      = '';
  String _displayResult   = '0';
  bool   _hasError        = false;
  bool   _isDegMode       = true;
  bool   _justEvaluated   = false; // true right after "=" so next digit starts fresh

  // ── Public getters ──────────────────────────────────────────────────────────
  String get expression    => _expression;
  String get displayResult => _displayResult;
  bool   get hasError      => _hasError;
  bool   get isDegMode     => _isDegMode;

  // ── Main entry point ────────────────────────────────────────────────────────
  void onButtonPressed(String label) {
    switch (label) {
      case 'C':  _clear();                    break;
      case '⌫':  _backspace();                break;
      case '=':  _evaluate();                 break;
      case 'sin': _append('sin(');            break;
      case 'cos': _append('cos(');            break;
      case 'tan': _append('tan(');            break;
      case 'log': _append('log(');            break;
      case '√':   _append('√(');              break;
      default:    _append(label);             break;
    }
    notifyListeners();
  }

  void toggleDegRad() {
    _isDegMode = !_isDegMode;
    notifyListeners();
  }

  // ── Private helpers ─────────────────────────────────────────────────────────
  void _clear() {
    _expression    = '';
    _displayResult = '0';
    _hasError      = false;
    _justEvaluated = false;
  }

  void _backspace() {
    if (_hasError) { _clear(); return; }
    if (_expression.isEmpty) return;

    // Delete multi-char tokens as one unit
    const chunks = ['sin(', 'cos(', 'tan(', 'log(', '√('];
    for (final c in chunks) {
      if (_expression.endsWith(c)) {
        _expression = _expression.substring(0, _expression.length - c.length);
        _liveEval();
        return;
      }
    }

    _expression    = _expression.substring(0, _expression.length - 1);
    _justEvaluated = false;
    _liveEval();
  }

  void _append(String token) {
    if (_hasError) {
      _clear();
      if (_isStartToken(token)) _expression = token;
      _liveEval();
      return;
    }

    if (_justEvaluated) {
      // After "=" – operators chain from result; digits start fresh
      if (_isOperatorToken(token)) {
        _expression = _displayResult + token;
      } else {
        _expression    = token;
        _displayResult = '0';
      }
      _justEvaluated = false;
    } else {
      _expression += token;
    }

    _liveEval();
  }

  // Live preview: silently ignore errors while user is still typing
  void _liveEval() {
    if (_expression.isEmpty) { _displayResult = '0'; return; }
    try {
      final v = _compute(_expression);
      if (v != null) _displayResult = _format(v);
    } catch (_) { /* keep last good result */ }
  }

  void _evaluate() {
    if (_expression.isEmpty) return;
    try {
      final v = _compute(_expression);
      if (v == null) { _setError(); return; }
      _displayResult = _format(v);
      _expression    = _displayResult; // mirror result into expression line
      _justEvaluated = true;
      _hasError      = false;
    } catch (_) {
      _setError();
    }
  }

  void _setError() {
    _displayResult = 'Error';
    _expression    = '';
    _hasError      = true;
    _justEvaluated = false;
  }

  // ── Core computation ────────────────────────────────────────────────────────
  double? _compute(String raw) {
    // 1. Normalise display glyphs → ASCII math
    String e = raw
        .replaceAll('÷', '/')
        .replaceAll('×', '*')
        .replaceAll('−', '-')
        .replaceAll('√(', 'sqrt(')
        .replaceAll('log(', 'log10(')
        .replaceAll('%', '/100');

    // 2. Degree-mode: wrap trig arguments with the deg→rad factor
    if (_isDegMode) {
      for (final fn in ['sin', 'cos', 'tan']) {
        e = _degWrap(e, fn);
      }
    }

    // 3. Implicit multiplication: 2( → 2*(  and )( → )*(
    e = e
        .replaceAllMapped(RegExp(r'(\d)\('),  (m) => '${m[1]}*(')
        .replaceAllMapped(RegExp(r'\)(\d)'),  (m) => ')*${m[1]}')
        .replaceAll(')(', ')*(');

    // 4. Parse & evaluate
    final exp    = Parser().parse(e);
    final cm     = ContextModel();
    cm.bindVariable(Variable('π'), Number(math.pi));
    cm.bindVariable(Variable('e'), Number(math.e));

    final result = exp.evaluate(EvaluationType.REAL, cm);
    if (result is! double || result.isNaN || result.isInfinite) return null;
    return result;
  }

  /// Rewrites `fn(arg)` → `fn((arg)*degToRad)` so trig accepts degrees.
  String _degWrap(String expr, String fn) {
    final buf     = StringBuffer();
    final trigger = '$fn(';
    int i = 0;
    while (i < expr.length) {
      if (expr.startsWith(trigger, i)) {
        i += trigger.length;
        int depth = 1;
        final start = i;
        while (i < expr.length && depth > 0) {
          if (expr[i] == '(') depth++;
          else if (expr[i] == ')') depth--;
          i++;
        }
        final inner = expr.substring(start, i - 1);
        buf.write('$fn(($inner)*${math.pi / 180})');
      } else {
        buf.write(expr[i++]);
      }
    }
    return buf.toString();
  }

  // ── Formatting ──────────────────────────────────────────────────────────────
  String _format(double v) {
    if (v.abs() >= 1e12 || (v != 0 && v.abs() < 1e-9)) {
      return v.toStringAsExponential(4).replaceAll(RegExp(r'\.?0+(e)'), r'$1');
    }
    if (v == v.truncate()) return v.truncate().toString();
    // Strip trailing zeros after rounding to 10 dp
    return double.parse(v.toStringAsFixed(10)).toString();
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────
  static bool _isStartToken(String t) =>
      RegExp(r'^[0-9]$').hasMatch(t) ||
      ['sin(', 'cos(', 'tan(', 'log(', '√(', '('].contains(t);

  static bool _isOperatorToken(String t) =>
      ['+', '−', '×', '÷', '^', '%'].contains(t);
}
