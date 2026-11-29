import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:slm_flutter/features/game/content_catalog.dart';

void main() {
  test('a store build can launch with fewer modules (SLM_MAX_MODULE)', () {
    final json = jsonDecode(File('assets/game/catalog/content_catalog.json').readAsStringSync()) as Map<String, dynamic>;
    final all = ContentCatalog.fromJson(json, maxModule: 0);
    final five = ContentCatalog.fromJson(json, maxModule: 5);
    bool open(CatalogRungDef r) => r.status == CatalogRungStatus.playable;
    expect(all.rungDefs.where((r) => r.moduleId == 'm6').every(open), isTrue);
    expect(five.rungDefs.where((r) => r.moduleId == 'm6').any(open), isFalse);
    expect(five.rungDefs.where(open).length, 150);
    expect(five.packsById['do_6_1_a']!.status, CatalogRungStatus.comingSoon);
    expect(five.packsById['do_5_1_a']!.status, all.packsById['do_5_1_a']!.status);
    five.validate();
  });
}
