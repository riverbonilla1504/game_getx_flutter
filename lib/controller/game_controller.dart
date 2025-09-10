import 'dart:math';
import 'package:get/get.dart';
import 'package:game_getx_flutter/model/player.dart';
import 'package:game_getx_flutter/model/game_point.dart';
import 'package:game_getx_flutter/model/game_colors.dart';

class GameController extends GetxController {
  static const int gridWidth = 8;
  static const int gridHeight = 8;

  final Rx<Player> player = Player(x: 3, y: 3).obs;
  final RxList<GamePoint> points = <GamePoint>[].obs;
  final RxInt score = 0.obs;
  final Rx<GameColors> currentColors = GameColors.colorSchemes[0].obs;

  final Random _random = Random();

  @override
  void onInit() {
    super.onInit();
    _generateRandomPoint();
  }

  void movePlayerUp() {
    player.value.moveUp();
    player.refresh();
    _checkPointCollision();
  }

  void movePlayerDown() {
    player.value.moveDown(gridHeight);
    player.refresh();
    _checkPointCollision();
  }

  void movePlayerLeft() {
    player.value.moveLeft();
    player.refresh();
    _checkPointCollision();
  }

  void movePlayerRight() {
    player.value.moveRight(gridWidth);
    player.refresh();
    _checkPointCollision();
  }

  void _checkPointCollision() {
    final Player currentPlayer = player.value;

    for (int i = points.length - 1; i >= 0; i--) {
      if (points[i].isAtPosition(currentPlayer.x, currentPlayer.y)) {
        final GamePoint collectedPoint = points[i];
        points.removeAt(i);
        score.value++;
        _changeColors(collectedPoint.color);
        _generateRandomPoint();
        break;
      }
    }
  }

  void _generateRandomPoint() {
    int newX, newY;
    bool isValidPosition = false;

    do {
      newX = _random.nextInt(gridWidth);
      newY = _random.nextInt(gridHeight);
      isValidPosition = !player.value.isAtPosition(newX, newY);
    } while (!isValidPosition);

    final List<GameColors> availableColors = GameColors.colorSchemes;
    GameColors randomColor;

    do {
      randomColor = availableColors[_random.nextInt(availableColors.length)];
    } while (randomColor == currentColors.value);

    points.add(GamePoint(x: newX, y: newY, color: randomColor));
  }

  void _changeColors(GameColors newColors) {
    currentColors.value = newColors;
  }

  void resetGame() {
    player.value = Player(x: 3, y: 3);
    player.refresh();
    points.clear();
    score.value = 0;
    currentColors.value = GameColors.colorSchemes[0];
    _generateRandomPoint();
  }
}
