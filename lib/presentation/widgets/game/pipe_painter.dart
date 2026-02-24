import 'package:flutter/material.dart';
import 'package:pipes/domain/models/pipe.dart';
import 'package:pipes/domain/models/side.dart';

class PipePainter extends CustomPainter {
  PipePainter({
    required this.pipe,
    required this.lineColor,
    required this.terminatorColor,
    required this.starterColor,
  });

  final Pipe pipe;
  final Color lineColor;
  final Color terminatorColor;
  final Color starterColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    // Draw lines
    for (var side in pipe.initialConnections) {
      final endpoint = switch (side) {
        Side.top => Offset(size.width / 2, 0),
        Side.right => Offset(size.width, size.height / 2),
        Side.bottom => Offset(size.width / 2, size.height),
        Side.left => Offset(0, size.height / 2),
      };
      canvas.drawLine(center, endpoint, paint);
    }

    // Markers
    switch (pipe) {
      case StarterPipe():
        canvas.drawCircle(center, 8, Paint()..color = starterColor);
        canvas.drawCircle(center, 3, Paint()..color = Colors.white);

      case TerminatorPipe():
        canvas.drawCircle(center, 7, Paint()..color = terminatorColor);

      case MiddlePipe():
        canvas.drawCircle(center, 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant PipePainter oldDelegate) {
    return oldDelegate.lineColor != lineColor ||
        oldDelegate.terminatorColor != terminatorColor ||
        oldDelegate.pipe != pipe;
  }
}
