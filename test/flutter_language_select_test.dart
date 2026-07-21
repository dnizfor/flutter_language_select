import 'package:flutter_language_select/utils/utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('filters languages by code without case sensitivity', () {
    final languages = Utils.filterLanguages(['EN', 'zh_cn']);

    expect(languages.map((language) => language['code']), ['en', 'zh_CN']);
  });

  test('uses zh_CN for Simplified Chinese', () {
    expect(Utils.getLanguageFromCode('zh_CN'), 'Chinese - Simplified');
    expect(
      Utils.languagesData.any((language) => language['code'] == 'zh'),
      isFalse,
    );
  });
}
