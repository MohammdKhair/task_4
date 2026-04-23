import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/painting.dart';
import 'package:task_4/components/background.dart';
import 'package:task_4/components/bird.dart';
import 'package:task_4/components/ground.dart';
import 'package:task_4/components/pip_group.dart';
import 'package:task_4/core/configuration.dart';

class FlappyBirdGame extends FlameGame with TapDetector, HasCollisionDetection {
  late Bird bird;
  Timer interval = Timer(Config.pipeInterval, repeat: true);
  bool isHit = false;
  late TextComponent score;
  @override
  FutureOr<void> onLoad() {
    addAll([
      Background(),
      bird = Bird(),
      Ground(),
      PipGroup(),
      score = buildScore(),
    ]);

    interval.onTick = () => add(PipGroup());

    return super.onLoad();
  }

  @override
  void onTap() {
    bird.fly();
    super.onTap();
  }

  TextComponent buildScore() {
    return TextComponent(
      position: Vector2(size.x / 2, size.y / 2 * 0.2),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 40,
          fontFamily: 'Game',
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  void update(double dt) {
    interval.update(dt);
    score.text = 'Score: ${bird.score}';
    super.update(dt);
  }
}
