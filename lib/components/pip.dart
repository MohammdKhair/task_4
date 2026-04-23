import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:task_4/core/assets.dart';
import 'package:task_4/core/configuration.dart';
import 'package:task_4/game/flappy_bird_game.dart';
import 'package:task_4/systems/pip_postion.dart';

class Pip extends SpriteComponent with HasGameReference<FlappyBirdGame> {
  final double hight;
  final PipPostion pipPostion;
  Pip({required this.hight, required this.pipPostion});

  @override
  FutureOr<void> onLoad() async {
    final pip = await Flame.images.load(Assets.pipe);
    final pipRotated = await Flame.images.load(Assets.pipeRotated);
    size = Vector2(50, hight);
    add(RectangleHitbox());

    switch (pipPostion) {
      case PipPostion.top:
        position.y = 0;
        sprite = Sprite(pipRotated);
        break;
      case PipPostion.bottom:
        position.y = game.size.y - size.y - Config.groundHeight;
        sprite = Sprite(pip);
        break;
    }
    return super.onLoad();
  }
}
