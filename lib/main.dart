import 'package:flutter/material.dart';

void main() {
  runApp(const ChessBoardApp());
}

class ChessBoardApp extends StatelessWidget {
  const ChessBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tabuleiro de Xadrez',
      home: Scaffold(
        backgroundColor: const Color(0xFF2B2927),
        appBar: AppBar(
          title: const Text('Tabuleiro de Xadrez'),
          backgroundColor: const Color(0xFF1E1C1A),
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: AspectRatio(
            aspectRatio: 1,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 64,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 8,
                ),
                itemBuilder: (context, index) {
                  final row = index ~/ 8;
                  final col = index % 8;
                  final isLight = (row + col) % 2 == 0;

                  return Container(
                    color: isLight
                        ? const Color(0xFFF0D9B5)
                        : const Color(0xFFB58863),
                    child: Center(
                      child: Text(
                        _pieceAt(row, col),
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _pieceAt(int row, int col) {
    if (row == 1) return '♟';
    if (row == 6) return '♙';

    const backRank = ['♜', '♞', '♝', '♛', '♚', '♝', '♞', '♜'];
    const whiteBackRank = ['♖', '♘', '♗', '♕', '♔', '♗', '♘', '♖'];

    if (row == 0) return backRank[col];
    if (row == 7) return whiteBackRank[col];
    return '';
  }
}
