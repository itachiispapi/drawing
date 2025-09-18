// In-Class Activity 04 – Drawing with Flutter | Team: Afton Goulding, Aidan Douglas
// Submission: GitHub: https://github.com/itachiispapi/drawing

import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const EmojiApp());

class EmojiApp extends StatelessWidget {
  const EmojiApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Emoji Drawing',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amber),
      home: const EmojiScreen(),
    );
  }
}

enum EmojiKind { party, heart, smiley }

class EmojiScreen extends StatefulWidget {
  const EmojiScreen({super.key});
  @override
  State<EmojiScreen> createState() => _EmojiScreenState();
}

class _EmojiScreenState extends State<EmojiScreen> {
  EmojiKind _kind = EmojiKind.party;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emoji Drawing')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Text('Emoji:'),
                const SizedBox(width: 12),
                DropdownButton<EmojiKind>(
                  value: _kind,
                  items: const [
                    DropdownMenuItem(value: EmojiKind.party, child: Text('Party Face')),
                    DropdownMenuItem(value: EmojiKind.heart, child: Text('Heart')),
                    DropdownMenuItem(value: EmojiKind.smiley, child: Text('Smiley')),
                  ],
                  onChanged: (v) => setState(() => _kind = v!),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => setState(() {}),
                  child: const Text('Redraw'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Center(
                child: CustomPaint(
                  size: const Size(360, 360),
                  painter: EmojiPainter(_kind),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmojiPainter extends CustomPainter {
  final EmojiKind kind;
  EmojiPainter(this.kind);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    switch (kind) {
      case EmojiKind.party:
        _drawPartyFace(canvas, c);
        break;
      case EmojiKind.heart:
        _drawHeart(canvas, c);
        break;
      case EmojiKind.smiley:
        _drawSmiley(canvas,c);
        break;
    }
  }

  void _drawPartyFace(Canvas canvas, Offset c) {
    final facePaint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFFFF176), Color(0xFFFFD54F)],
        radius: 0.9,
      ).createShader(Rect.fromCircle(center: c, radius: 110));
    canvas.drawCircle(c, 110, facePaint);

    final eyePaint = Paint()..color = Colors.black87;
    canvas.drawCircle(c + const Offset(-40, -25), 10, eyePaint);
    canvas.drawCircle(c + const Offset(40, -25), 10, eyePaint);

    final smilePaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(center: c + const Offset(0, 10), width: 120, height: 90),
      pi * 0.15,
      pi * 0.7,
      false,
      smilePaint,
    );

    final hatTop = c + const Offset(0, -150);
    final hatLeft = c + const Offset(-60, -40);
    final hatRight = c + const Offset(60, -40);
    final hatPath = Path()
      ..moveTo(hatTop.dx, hatTop.dy)
      ..lineTo(hatLeft.dx, hatLeft.dy)
      ..lineTo(hatRight.dx, hatRight.dy)
      ..close();
    final hatPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Colors.deepPurple, Colors.pink],
      ).createShader(Rect.fromPoints(hatTop, hatRight));
    canvas.drawPath(hatPath, hatPaint);

    final stripe = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;
    for (double t = 0.25; t < 0.9; t += 0.2) {
      final p1 = Offset(_lerp(hatTop.dx, hatLeft.dx, t), _lerp(hatTop.dy, hatLeft.dy, t));
      final p2 = Offset(_lerp(hatTop.dx, hatRight.dx, t), _lerp(hatTop.dy, hatRight.dy, t));
      canvas.drawLine(p1, p2, stripe);
    }

    final blowerBase = c + const Offset(50, 35);
    final blowerPaint = Paint()
      ..color = Colors.blueAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    final path = Path()..moveTo(blowerBase.dx, blowerBase.dy);
    for (double a = 0; a < 2.5 * pi; a += 0.2) {
      final r = 6 + a * 6;
      path.lineTo(blowerBase.dx + cos(a) * r, blowerBase.dy + sin(a) * r);
    }
    canvas.drawPath(path, blowerPaint);

    final conf = [
      Colors.redAccent,
      Colors.lightBlue,
      Colors.greenAccent,
      Colors.orange,
      Colors.purpleAccent,
    ];
    final spots = [
      c + const Offset(-150, -60),
      c + const Offset(150, -40),
      c + const Offset(-130, 20),
      c + const Offset(140, 30),
      c + const Offset(0, -100),
      c + const Offset(110, 100),
      c + const Offset(-110, 100),
    ];
    for (int i = 0; i < spots.length; i++) {
      canvas.drawCircle(spots[i], 6, Paint()..color = conf[i % conf.length]);
    }
  }

  void _drawSmiley(Canvas canvas, Offset c) {
    final facePaint = Paint()..color = const Color(0xFFFFEB3B); 
    canvas.drawCircle(c, 110, facePaint);

    final eyePaint = Paint()..color = Colors.black;
    canvas.drawCircle(c + const Offset(-35, -25), 12, eyePaint);
    canvas.drawCircle(c + const Offset(35, -25), 12, eyePaint);

    final smilePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(center: c + const Offset(0, 20), width: 150, height: 110),
      pi * 0.15,
      pi * 0.70,
      false,
      smilePaint,
    )
    ;
  }

  void _drawHeart(Canvas canvas, Offset c) {
    final w = 200.0;
    final h = 180.0;
    final path = Path()
      ..moveTo(c.dx, c.dy + h * 0.30)
      ..cubicTo(
        c.dx + w * 0.50, c.dy + h * 0.05,
        c.dx + w * 0.50, c.dy - h * 0.55,
        c.dx, c.dy - h * 0.30,
      )
      ..cubicTo(
        c.dx - w * 0.50, c.dy - h * 0.55,
        c.dx - w * 0.50, c.dy + h * 0.05,
        c.dx, c.dy + h * 0.30,
      )
      ..close();

    final bounds = path.getBounds();
    final fill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFF5252), Color(0xFFFF8A80)],
      ).createShader(bounds);
    canvas.drawPath(path, fill);

    final stroke = Paint()
      ..color = Colors.red.shade900
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, stroke);
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;

  @override
  bool shouldRepaint(covariant EmojiPainter oldDelegate) => oldDelegate.kind != kind;
}
