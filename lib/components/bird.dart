import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/widgets.dart';
import 'package:task_4/core/assets.dart';
import 'package:task_4/core/configuration.dart';
import 'package:task_4/game/flappy_bird_game.dart';
import 'package:task_4/systems/bird_movement.dart';

class Bird extends SpriteGroupComponent<BirdMovement>
    with HasGameReference<FlappyBirdGame>, CollisionCallbacks {
  Bird();
  int score = 0;
  @override
  FutureOr<void> onLoad() async {
    final birdMidFalp = await game.loadSprite(Assets.birdMidFlap);
    final birdUpFlap = await game.loadSprite(Assets.birdUpFlap);
    final birdDownFlap = await game.loadSprite(Assets.birdDownFlap);

    size = Vector2(50, 40);
    position = Vector2(50, game.size.y / 2 - size.y / 2);

    sprites = {
      BirdMovement.middle: birdMidFalp,
      BirdMovement.up: birdUpFlap,
      BirdMovement.down: birdDownFlap,
    };
    current = BirdMovement.middle;

    add(CircleHitbox());
    return super.onLoad();
  }

  void fly() {
    add(
      MoveByEffect(
        Vector2(0, Config.gravity),
        EffectController(duration: 0.2, curve: Curves.decelerate),
        onComplete: () => current = BirdMovement.down,
      ),
    );
    current = BirdMovement.up;
    FlameAudio.play(Assets.flying);
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    gameOver();
  }

  void reset() {
    position = Vector2(50, game.size.y / 2 - size.y / 2);
    score = 0;
  }

  void gameOver() {
    FlameAudio.play(Assets.collision);
    game.isHit = true;
    game.overlays.add('gameOver');
    game.pauseEngine();
  }

  @override
  void update(double dt) {
    position.y += Config.birdVelocity * dt;
    if (position.y < 1) {
      gameOver();
    }
    super.update(dt);
  }
}
