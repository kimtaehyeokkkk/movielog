import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/about_screen.dart';
import 'package:movielog/data/services/app_info_service.dart';
import 'package:movielog/view_models/about_view_model.dart';
import 'package:provider/provider.dart';

class _FakeAppInfo extends AppInfoService {
  _FakeAppInfo({this.fail = false});

  final bool fail;

  @override
  Future<String> getVersionLabel() async {
    if (fail) throw Exception('MissingPluginException');
    return '1.0.0 (1)';
  }
}

Widget _app(AboutViewModel vm) => MaterialApp(
      home: ChangeNotifierProvider<AboutViewModel>.value(
        value: vm,
        child: const AboutScreen(),
      ),
    );

void main() {
  test('버전을 읽으면 "버전 이름 (빌드 번호)" 문구가 된다', () async {
    final vm = AboutViewModel(_FakeAppInfo());
    expect(vm.versionLabel, '확인 중...');

    await vm.load();
    expect(vm.versionLabel, '1.0.0 (1)');
  });

  test('버전 읽기에 실패해도 화면 전체가 아니라 문구만 바뀐다', () async {
    final vm = AboutViewModel(_FakeAppInfo(fail: true));
    await vm.load();
    expect(vm.versionLabel, '확인할 수 없음');
  });

  test('화면이 사라진 뒤 도착한 버전은 알리지 않는다', () async {
    final vm = AboutViewModel(_FakeAppInfo());
    var notified = false;
    vm.addListener(() => notified = true);

    final loading = vm.load();
    vm.dispose();
    await loading;

    expect(notified, isFalse);
  });

  testWidgets('앱 정보 화면에 이름·버전·TMDB 출처 문구가 보인다', (tester) async {
    final vm = AboutViewModel(_FakeAppInfo());
    await tester.pumpWidget(_app(vm));
    await vm.load();
    await tester.pumpAndSettle();

    expect(find.text('앱 정보'), findsOneWidget);
    expect(find.text('MovieLog'), findsOneWidget);
    expect(find.text('버전 1.0.0 (1)'), findsOneWidget);
    expect(find.text(AboutScreen.tmdbNotice), findsOneWidget);
    expect(find.text('https://www.themoviedb.org'), findsOneWidget);
  });
}
