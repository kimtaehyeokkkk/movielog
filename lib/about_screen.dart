import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movielog/theme/app_colors.dart';
import 'package:movielog/theme/app_text_styles.dart';
import 'package:movielog/view_models/about_view_model.dart';
import 'package:movielog/widgets/common_app_bar.dart';
import 'package:provider/provider.dart';

// 10주차: 앱 정보 화면. 버전과 TMDB 출처를 보여준다.
// 글자 스타일은 TextStyle을 직접 만들지 않고 1주차 AppTextStyles를 쓴다.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  // TMDB FAQ 안내 문구를 그대로 쓴다.
  static const tmdbNotice =
      'This product uses the TMDB API but is not endorsed or certified by TMDB.';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      appBar: CommonAppBar(
        title: '앱 정보',
        centerTitle: true,
        onBack: () => context.canPop() ? context.pop() : context.go('/my'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 48),
          Center(
            child: Image.asset('assets/logos/movielog_logo.png', width: 84),
          ),
          const SizedBox(height: 32),
          const Text(
            'MovieLog',
            textAlign: TextAlign.center,
            style: AppTextStyles.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            '버전 $versionLabel',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall,
          ),
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.gray),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '영화 정보 · TMDB',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.violet,
                  ),
                ),
                const SizedBox(height: 12),
                // 공식 로고의 색·비율·방향을 바꾸지 않는다. MovieLog 로고(84)보다 크게 보이지 않게 폭만 지정.
                Image.asset('assets/logos/tmdb_logo.png', width: 120),
                const SizedBox(height: 16),
                const Text(tmdbNotice, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 10),
                const SelectableText(
                  'https://www.themoviedb.org',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('오픈소스 라이선스', style: AppTextStyles.titleMedium),
          const SizedBox(height: 16),
          const Text(
            'Manrope · Material Symbols',
            style: AppTextStyles.bodyMedium,
          ),
          TextButton(
            onPressed: () => showLicensePage(
              context: context,
              applicationName: 'MovieLog',
            ),
            child: const Text('Flutter/패키지 라이선스 보기'),
          ),
        ],
      ),
    );
  }
}
