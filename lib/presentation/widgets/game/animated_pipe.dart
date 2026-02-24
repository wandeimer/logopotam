import 'package:pipes/domain/models/pipe.dart';
import 'package:flutter/material.dart';
import 'package:pipes/presentation/widgets/game/pipe_painter.dart';

class AnimatedPipe extends StatefulWidget {
  final Pipe pipe;

  const AnimatedPipe({super.key, required this.pipe});

  @override
  State<AnimatedPipe> createState() => _AnimatedPipeState();
}

class _AnimatedPipeState extends State<AnimatedPipe> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late Animation<Color?> _lineColorAnimation;
  late Animation<Color?> _terminatorColorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _configureTweens(initial: true);
  }

  @override
  void didUpdateWidget(covariant AnimatedPipe oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.pipe.isActivated != widget.pipe.isActivated) {
      _configureTweens();
      _controller.forward(from: 0);
    }
  }

  void _configureTweens({bool initial = false}) {
    final beginLine = widget.pipe.isActivated ? Colors.grey : Colors.green;

    final endLine = widget.pipe.isActivated ? Colors.green : Colors.grey;

    _lineColorAnimation =
        ColorTween(
          begin: initial ? endLine : beginLine,
          end: endLine,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeInOut,
          ),
        );

    _terminatorColorAnimation =
        ColorTween(
          begin: widget.pipe.isActivated ? Colors.amber.shade200 : Colors.yellow.shade800,
          end: widget.pipe.isActivated ? Colors.yellow.shade800 : Colors.amber.shade200,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: PipePainter(
            pipe: widget.pipe,
            lineColor: _lineColorAnimation.value ?? Colors.grey,
            terminatorColor: _terminatorColorAnimation.value ?? Colors.amber,
            starterColor: Colors.green,
          ),
        );
      },
    );
  }
}
