import 'dart:async';
import 'package:flutter/material.dart';
// import '../../../core/navigation/nav.dart';
// import '../../../core/storage/local_storage.dart';
// import '../../language/language_select_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    animation = Tween<double>(begin: 0, end: 1).animate(controller)
      ..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          // _navigate();
        }
      });

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // Future<void> _navigate() async {
  //   final lang = await LocalStorage.getLanguage();
  //   Nav.pushReplace(context, const LanguageSelectScreen());
  // }

  @override
  Widget build(BuildContext context) {
    final progress = animation.value;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("/assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              ShaderMask(
                shaderCallback: (bounds) =>
                    const LinearGradient(
                      colors: [
                        Color(0xFFFFA500), 
                        Color(0xFFFFD700),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ).createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                    ),
                child: const Text(
                  "AI Stylist",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    // Lưu ý: Phải để màu trắng ở đây để Shader đè lên được
                    color: Colors.white,
                  ),
                ),
              ),
              const Text(
                "Outfit Maker Book",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),

              Text(
                "Loading (${(progress * 100).toInt()}%)",
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 16 / 12,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 10),

              // Gradient progress bar
              SizedBox(
                width: 300,
                height: 6,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          Container(
                            width: constraints.maxWidth,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          Container(
                            width: constraints.maxWidth * progress,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color.fromARGB(255, 254, 229, 90), Color(0xFFFFA500)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),


              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
