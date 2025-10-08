import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const LiquidSplashApp());

class LiquidSplashApp extends StatelessWidget {
  const LiquidSplashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liquid Splash',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system, // 👈 auto-switches by system
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const LiquidGradientSplash(),
    );
  }
}

class LiquidGradientSplash extends StatefulWidget {
  const LiquidGradientSplash({super.key});

  @override
  State<LiquidGradientSplash> createState() => _LiquidGradientSplashState();
}

class _LiquidGradientSplashState extends State<LiquidGradientSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  double _sinePhase(double phase) {
    final double v = (_ctrl.value + phase) % 1.0;
    return (math.sin(v * 2 * math.pi) * 0.5) + 0.5;
  }

  Widget _liquidCircle({
    required double factor,
    required Color color,
    required double phase,
    required double amplitude,
    required Size screen,
  }) {
    final double sine = _sinePhase(phase);
    final double base = math.max(screen.width, screen.height);
    final double size = base * factor;
    final double scale = 0.85 + sine * amplitude;
    final double opacity = (0.10 + sine * 0.18).clamp(0.03, 0.7);

    return Transform.scale(
      scale: scale,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: opacity),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: opacity * 0.9),
              blurRadius: 80,
              spreadRadius: 20,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.of(context).size;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // 💡 Dynamic color palettes
    final gradientColors = isDark
        ? const [Color(0xFF0A0A0A), Color(0xFF10131A), Color(0xFF1B1B20)]
        : const [Color(0xFFF7FBFF), Color(0xFFF2F9F7), Color(0xFFFFFBF8)];

    final waveColors = isDark
        ? [
            const Color(0xFF3A7BD5),
            const Color(0xFF3A6073),
            const Color(0xFF232526),
          ]
        : [
            const Color(0xFFBFE9FF),
            const Color(0xFFDFF7F0),
            const Color(0xFFFFEFE8),
          ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _ctrl,
            builder: (context, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  _liquidCircle(
                    factor: 1.8,
                    color: waveColors[0],
                    phase: 0.0,
                    amplitude: 0.30,
                    screen: screen,
                  ),
                  _liquidCircle(
                    factor: 1.5,
                    color: waveColors[1],
                    phase: 0.25,
                    amplitude: 0.34,
                    screen: screen,
                  ),
                  _liquidCircle(
                    factor: 1.2,
                    color: waveColors[2],
                    phase: 0.5,
                    amplitude: 0.38,
                    screen: screen,
                  ),

                  // Centered logo pulse
                  Transform.translate(
                    offset: Offset(0, math.sin(_ctrl.value * 2 * math.pi) * 6),
                    child: Transform.scale(
                      scale:
                          0.98 + (math.sin(_ctrl.value * 2 * math.pi) * 0.02),
                      child: child,
                    ),
                  ),
                ],
              );
            },
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withValues(alpha: 0.4)
                        : Colors.black.withValues(alpha: 0.06),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),

              // 🖼️ Replace FlutterLogo with your own brand/logo widget or image.
              child: const FlutterLogo(size: 86),
            ),
          ),
        ),
      ),
    );
  }
}
