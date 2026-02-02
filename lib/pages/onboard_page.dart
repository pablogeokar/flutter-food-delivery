import 'package:flutter/material.dart';
import 'package:food_delivery/consts.dart';
import 'package:food_delivery/models/onboard_model.dart';

class AppOnBoardPage extends StatefulWidget {
  const AppOnBoardPage({super.key});

  @override
  State<AppOnBoardPage> createState() => _AppOnBoardPageState();
}

class _AppOnBoardPageState extends State<AppOnBoardPage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBlack,
      body: SafeArea(
        child: PageView.builder(
          itemCount: onboards.length,
          onPageChanged: (index) {
            setState(() => currentIndex = index);
          },
          itemBuilder: (context, index) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final maxHeight = constraints.maxHeight;
                final maxWidth = constraints.maxWidth;

                return Stack(
                  alignment: .topCenter,
                  children: [
                    // 🔹 Imagem
                    Positioned(
                      top: -maxHeight * 0.08,
                      child: Image.asset(
                        onboards[index].image,
                        height: maxHeight * 0.55,
                        fit: .contain,
                      ),
                    ),

                    // 🔹 Conteúdo textual
                    Positioned(
                      top: maxHeight * 0.58,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: .symmetric(horizontal: 25),
                        child: Column(
                          crossAxisAlignment: .start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              onboards[index].title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: .bold,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              onboards[index].description,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 22,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // 🔹 Indicador + Botão
                    Positioned(
                      bottom: 30,
                      left: 0,
                      right: 0,
                      child: Column(
                        children: [
                          // Indicador
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              onboards.length,
                              (i) => AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                height: 5,
                                width: currentIndex == i ? 50 : 20,
                                margin: .only(right: 10),
                                decoration: BoxDecoration(
                                  color: currentIndex == i
                                      ? Colors.white
                                      : Colors.white.withValues(alpha: .4),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Botão
                          SizedBox(
                            width: maxWidth - 60,
                            height: 55,
                            child: MaterialButton(
                              onPressed: () {},
                              color: kOrange,
                              shape: RoundedRectangleBorder(
                                borderRadius: .circular(15),
                              ),
                              child: const Text(
                                "Get Started",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
