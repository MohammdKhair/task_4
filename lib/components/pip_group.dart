import 'dart:async';
import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:task_4/components/pip.dart';
import 'package:task_4/core/assets.dart';
import 'package:task_4/core/configuration.dart';
import 'package:task_4/game/flappy_bird_game.dart';
import 'package:task_4/systems/pip_postion.dart';

class PipGroup extends PositionComponent with HasGameReference<FlappyBirdGame> {
  PipGroup();
  final _random = Random();
  @override
  FutureOr<void> onLoad() {
    position.x = game.size.x;
    final heightMinusGround = game.size.y - Config.groundHeight;
    final spacing = 100 + _random.nextDouble() * (heightMinusGround / 4);
    final centerY =
        spacing + _random.nextDouble() * (heightMinusGround - spacing);
    addAll([
      Pip(hight: centerY - spacing / 2, pipPostion: PipPostion.top),
      Pip(
        hight: heightMinusGround - (centerY + spacing / 2),
        pipPostion: PipPostion.bottom,
      ),
    ]);
    add(RectangleHitbox());
    return super.onLoad();
  }

  void updateScore() {
    game.bird.score += 1;
    FlameAudio.play(Assets.point);
  }

  @override
  void update(double dt) {
    position.x -= Config.gameSpeed * dt;
    if (position.x < -10) {
      removeFromParent();
      updateScore();
    }

    if (game.isHit) {
      removeFromParent();
      game.isHit = false;
    }
    super.update(dt);
  }
}
