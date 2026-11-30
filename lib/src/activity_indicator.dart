// Adapted from Flutter's CupertinoActivityIndicator.
// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found at https://github.com/flutter/flutter/blob/master/LICENSE.

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

const double _radius = 10.0;

// iOS systemGray, visible on both light and dark backgrounds.
const Color _color = Color(0xFF8E8E93);

// Tick alphas of the native iOS indicator, starting at the active tick.
const List<int> _tickAlphas = [47, 47, 47, 47, 72, 97, 122, 147];

const RRect _tick = RRect.fromLTRBXY(
  -1.0,
  -_radius / 3.0,
  1.0,
  -_radius,
  1.0,
  1.0,
);

/// An iOS-style activity indicator that spins clockwise.
class ActivityIndicator extends StatefulWidget {
  const ActivityIndicator({super.key});

  @override
  State<ActivityIndicator> createState() => _ActivityIndicatorState();
}

class _ActivityIndicatorState extends State<ActivityIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _radius * 2,
      child: CustomPaint(painter: _ActivityIndicatorPainter(_controller)),
    );
  }
}

class _ActivityIndicatorPainter extends CustomPainter {
  _ActivityIndicatorPainter(this.position) : super(repaint: position);

  final Animation<double> position;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final tickCount = _tickAlphas.length;
    final activeTick = (tickCount * position.value).floor();

    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);

    for (var i = 0; i < tickCount; i++) {
      paint.color = _color.withAlpha(_tickAlphas[(i - activeTick) % tickCount]);
      canvas.drawRRect(_tick, paint);
      canvas.rotate(2 * math.pi / tickCount);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_ActivityIndicatorPainter oldDelegate) {
    return oldDelegate.position != position;
  }
}
