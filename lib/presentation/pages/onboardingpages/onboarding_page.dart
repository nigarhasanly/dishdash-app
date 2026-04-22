import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../widgets/buttons.dart';
import '../login_page.dart';

class OnboardingPageData {
  final String title;
  final String subtitle;
  final String imagePath;

  const OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });
}

class OnboardingPageView extends StatelessWidget {
  final OnboardingPageData data;
  final VoidCallback onContinue;
  final String buttonLabel;

  const OnboardingPageView({
    super.key,
    required this.data,
    required this.onContinue,
    this.buttonLabel = 'Continue',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 100.0, left: 16.0),
          child: Text(
            data.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            data.subtitle,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ),
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Image.asset(
              data.imagePath,
              width: double.infinity,
              height: 740,
              fit: BoxFit.cover,
            ),
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 284,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xffFFFDF9), Colors.transparent],
                  ),
                ),
              ),
            ),
            const Positioned(
              top: 540,
              left: 0,
              right: 0,
              height: 200,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xffFFFDF9)],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 50,
              child: SizedBox(
                width: 207,
                height: 45,
                child: PrimaryButton(
                  label: buttonLabel,
                  text: buttonLabel,
                  onPressed: onContinue,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _pageController = PageController();
  int _currentPage = 0;

  static const _pages = [
    OnboardingPageData(
      title: 'Get inspired',
      subtitle: 'Get inspired with our daily recipe recommendations.',
      imagePath: 'assets/images/Frame 582.png',
    ),
    OnboardingPageData(
      title: 'Get an increase your skills',
      subtitle: 'Learn essential cooking techniques at your own pace.',
      imagePath: 'assets/images/Group 578.png',
    ),
  ];

  Future<void> _nextPage() async {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('onboarding_seen', false);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (i) => setState(() => _currentPage = i),
        itemCount: _pages.length,
        itemBuilder: (_, i) => OnboardingPageView(
          data: _pages[i],
          onContinue: _nextPage,
          buttonLabel: 'Continue',
        ),
      ),
    );
  }
}
