import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const JogoApp());
}

class JogoApp extends StatelessWidget {
  const JogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Desvia Bloco',
      theme: ThemeData.dark(),
      home: const TelaDoJogo(),
    );
  }
}

class TelaDoJogo extends StatefulWidget {
  const TelaDoJogo({super.key});

  @override
  State<TelaDoJogo> createState() => _TelaDoJogoState();
}

class _TelaDoJogoState extends State<TelaDoJogo> {
  double jogadorX = 0.0; // -1 (esquerda) até 1 (direita)
  double obstaculoX = 0.0;
  double obstaculoY = -1.2;
  int pontos = 0;
  bool gameOver = false;
  Timer? timer;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    iniciarJogo();
  }

  void iniciarJogo() {
    timer?.cancel();
    setState(() {
      jogadorX = 0.0;
      obstaculoX = (random.nextDouble() * 2) - 1;
      obstaculoY = -1.2;
      pontos = 0;
      gameOver = false;
    });

    timer = Timer.periodic(const Duration(milliseconds: 25), (t) {
      if (gameOver) return;

      setState(() {
        obstaculoY += 0.04;

        // Colisão simples perto da base
        if (obstaculoY > 0.72 &&
            obstaculoY < 0.95 &&
            (obstaculoX - jogadorX).abs() < 0.25) {
          gameOver = true;
          t.cancel();
        } else if (obstaculoY > 1.2) {
          pontos++;
          obstaculoY = -1.2;
          obstaculoX = (random.nextDouble() * 2) - 1;
        }
      });
    });
  }

  void moverJogador(double dx, double larguraTela) {
    if (gameOver) return;
    setState(() {
      jogadorX = (jogadorX + (dx / (larguraTela / 2))).clamp(-0.9, 0.9);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text('Pontos: $pontos')),
      body: GestureDetector(
        onHorizontalDragUpdate: (detalhes) {
          moverJogador(detalhes.delta.dx, largura);
        },
        child: Stack(
          children: [
            Align(
              alignment: Alignment(obstaculoX, obstaculoY),
              child: Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            Align(
              alignment: Alignment(jogadorX, 0.85),
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.cyanAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            if (gameOver)
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Fim de jogo!',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: iniciarJogo,
                      child: const Text('Jogar de novo'),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
