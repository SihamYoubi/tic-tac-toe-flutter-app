import 'package:flutter/material.dart';

class GameProvider extends ChangeNotifier {
  List<String> _board = List.filled(9, '');
  bool _xTurn = true;
  String _winner = '';

  List<String> get board => _board;
  bool get xTurn => _xTurn;
  String get winner => _winner;

  void reset() {
    _board = List.filled(9, '');
    _xTurn = true;
    _winner = '';
    notifyListeners();
  }

  void play(int index) {
    if (_board[index] != '' || _winner != '') return;

    _board[index] = _xTurn ? 'X' : 'O';
    _xTurn = !_xTurn;
    _checkWinner();
    notifyListeners();
  }

  void _checkWinner() {
    const lines = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6],
    ];

    for (final line in lines) {
      final a = line[0], b = line[1], c = line[2];
      if (_board[a] != '' && _board[a] == _board[b] && _board[b] == _board[c]) {
        _winner = _board[a];
        return;
      }
    }

    if (!_board.contains('')) {
      _winner = 'Égalité';
    }
  }
}
