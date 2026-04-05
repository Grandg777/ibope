import 'package:flutter/material.dart';
import 'dart:math';

class ShapesGameScreen extends StatefulWidget {
  const ShapesGameScreen({super.key});

  @override
  State<ShapesGameScreen> createState() => _ShapesGameScreenState();
}

class _ShapesGameScreenState extends State<ShapesGameScreen> {
  final List<Map<String, dynamic>> _shapes = [
    {'name': 'Круг', 'emoji': '⭕', 'widget': const _CircleShape()},
    {'name': 'Квадрат', 'emoji': '🟥', 'widget': const _SquareShape()},
    {'name': 'Треугольник', 'emoji': '🔺', 'widget': const _TriangleShape()},
    {'name': 'Звезда', 'emoji': '⭐', 'widget': const _StarShape()},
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
    _currentIndex = random.nextInt(_shapes.length);
    final correct = _shapes[_currentIndex];
    final others = List<Map<String, dynamic>>.from(_shapes)
      ..remove(correct)
      ..shuffle();
    _options = [correct, ...others.take(3)]..shuffle();
    _isCorrect = null;
  }

  void _checkAnswer(String answer) {
    final correct = _shapes[_currentIndex]['name'] as String;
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
    final current = _shapes[_currentIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFBE0B),
        title: const Text('🔷 Найди фигуру', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
            const Text('Что это за фигура?',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436))),
            const SizedBox(height: 30),
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: const Color(0xFFFFBE0B).withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(child: current['widget'] as Widget),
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
                        color: const Color(0xFFFFBE0B),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFFBE0B).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          '${option['emoji']}  ${option['name']}',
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

class _CircleShape extends StatelessWidget {
  const _CircleShape();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110, height: 110,
      decoration: const BoxDecoration(
        color: Color(0xFFFF6B6B),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SquareShape extends StatelessWidget {
  const _SquareShape();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110, height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFF4ECDC4),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _TriangleShape extends StatelessWidget {
  const _TriangleShape();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(110, 110),
      painter: _TrianglePainter(),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFFFBE0B);
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StarShape extends StatelessWidget {
  const _StarShape();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(110, 110),
      painter: _StarPainter(),
    );
  }
}

class _StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF9B59B6);
    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final outerR = size.width / 2;
    final innerR = size.width / 4;
    for (int i = 0; i < 10; i++) {
      final r = i.isEven ? outerR : innerR;
      final angle = (i * pi / 5) - pi / 2;
      final x = cx + r * cos(angle);
      final y = cy + r * sin(angle);
      if (i == 0) path.moveTo(x, y);
      else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}