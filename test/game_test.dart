import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_girih_desenleri/oyun_girih_desenleri.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(girihDesenleriConfig.title.length, 33);
    expect(girihDesenleriConfig.tagline.length, 33);
    for (final s in girihDesenleriConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(girihDesenleriConfig.gameId, girihDesenleriId);
    expect(girihDesenleriRules.gameId, girihDesenleriId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(girihDesenleriRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: girihDesenleriId, optionalMechanics: girihDesenleriRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(girihDesenleriRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
