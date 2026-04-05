import 'package:flutter/material.dart';
import 'dart:math';

class NumbersGameScreen extends StatefulWidget {
  const NumbersGameScreen({super.key});

  @override
  State<NumbersGameScreen> createState() => _NumbersGameScreenState();
}

class _NumbersGameScreenState extends State<NumbersGameScreen> {
  int _targetNumber = 1;
  int _score = 0;
  bool? _isCorrect;
  List<int> _options = [];

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    final random = Random();
    _targetNumber = random.nextInt(9) + 1;
    final others = List.generate(9, (i) => i + 1)
      ..remove(_targetNumber)
      ..shuffle();
    _options = [_targetNumber, ...others.take(3)]..shuffle();
    _isCorrect = null;
  }

  void _checkAnswer(int answer) {
    setState(() {
      _isCorrect = answer == _targetNumber;
      if (_isCorrect!) _score++;
    });
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _generateQuestion());
    });
  }

  String _getEmojis(int count) {
    const emojis = ['🍎', '🌟', '🐱', '🎈', '🦋', '🍦', '🐶', '🌸', '🎯'];
    return List.filled(count, emojis[_targetNumber - 1]).join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FFFD),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4ECDC4),
        title: const Text('🔢 Считаем вместе', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('⭐ $_score',
                  style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text('Сколько здесь предметов?',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF4ECDC4).withOpacity(0.15),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                _getEmojis(_targetNumber),
                style: const TextStyle(fontSize: 36),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            if (_isCorrect != null)
              Text(
                _isCorrect! ? '🎉 Правильно!' : '😢 Попробуй ещё!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _isCorrect! ? Colors.green : Colors.red,
                ),
              ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2,
                children: _options.map((number) {
                  return GestureDetector(
                    onTap: _isCorrect != null ? null : () => _checkAnswer(number),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF4ECDC4),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF4ECDC4).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          '$number',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}