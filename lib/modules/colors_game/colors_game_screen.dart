import 'package:flutter/material.dart';
import 'dart:math';

class ColorsGameScreen extends StatefulWidget {
  const ColorsGameScreen({super.key});

  @override
  State<ColorsGameScreen> createState() => _ColorsGameScreenState();
}

class _ColorsGameScreenState extends State<ColorsGameScreen> {
  final List<Map<String, dynamic>> _colors = [
    {'name': 'Красный', 'color': Colors.red, 'emoji': '🔴'},
    {'name': 'Синий', 'color': Colors.blue, 'emoji': '🔵'},
    {'name': 'Зелёный', 'color': Colors.green, 'emoji': '🟢'},
    {'name': 'Жёлтый', 'color': Colors.yellow, 'emoji': '🟡'},
    {'name': 'Оранжевый', 'color': Colors.orange, 'emoji': '🟠'},
    {'name': 'Фиолетовый', 'color': Colors.purple, 'emoji': '🟣'},
  ];

  int _currentIndex = 0;
  int _score = 0;
  bool? _isCorrect;
  List<Map<String, dynamic>> _options = [];

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    final random = Random();
    _currentIndex = random.nextInt(_colors.length);
    final correct = _colors[_currentIndex];
    final others = List<Map<String, dynamic>>.from(_colors)
      ..remove(correct)
      ..shuffle();
    _options = [correct, ...others.take(3)]..shuffle();
    _isCorrect = null;
  }

  void _checkAnswer(String answer) {
    final correct = _colors[_currentIndex]['name'] as String;
    setState(() {
      _isCorrect = answer == correct;
      if (_isCorrect!) _score++;
    });
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _generateQuestion());
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _colors[_currentIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6B6B),
        title: const Text('🎨 Угадай цвет', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
            const Text('Какого цвета этот кружок?',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
            const SizedBox(height: 30),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: current['color'] as Color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (current['color'] as Color).withOpacity(0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (_isCorrect != null)
              Text(
                _isCorrect! ? '🎉 Правильно!' : '😢 Не угадал',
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
                children: _options.map((option) {
                  return GestureDetector(
                    onTap: _isCorrect != null ? null : () => _checkAnswer(option['name'] as String),
                    child: Container(
                      decoration: BoxDecoration(
                        color: option['color'] as Color,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: (option['color'] as Color).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          option['name'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            shadows: [Shadow(color: Colors.black26, blurRadius: 4)],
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