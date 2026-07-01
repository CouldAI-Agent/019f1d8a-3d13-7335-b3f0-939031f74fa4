import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

void main() {
  runApp(const AnimationShowcaseApp());
}

class AnimationShowcaseApp extends StatelessWidget {
  const AnimationShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animation Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StaggeredAuroraPage(),
      },
    );
  }
}

class StaggeredAuroraPage extends StatefulWidget {
  const StaggeredAuroraPage({super.key});

  @override
  State<StaggeredAuroraPage> createState() => _StaggeredAuroraPageState();
}

class _StaggeredAuroraPageState extends State<StaggeredAuroraPage>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _uiController;

  @override
  void initState() {
    super.initState();
    // Continuous background animation
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    // Staggered UI entry animation
    _uiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..forward();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _uiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Animated Aurora Background
          AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              return CustomPaint(
                painter: AuroraPainter(animationValue: _backgroundController.value),
                size: Size.infinite,
              );
            },
          ),
          
          // 2. Glassmorphism UI with Staggered Animations
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAnimatedElement(
                    delay: 0.1,
                    child: const Text(
                      'Discover\nThe Universe',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                        letterSpacing: -1.5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildAnimatedElement(
                    delay: 0.3,
                    child: Text(
                      'Experience the most beautiful animations crafted purely with Flutter and Mathematics.',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white.withOpacity(0.7),
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  _buildAnimatedElement(
                    delay: 0.5,
                    child: const GlassCard(
                      title: 'Fluid Dynamics',
                      subtitle: 'CustomPainters in motion',
                      icon: Icons.waves,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedElement(
                    delay: 0.7,
                    child: const GlassCard(
                      title: 'Staggered Entry',
                      subtitle: 'Interval based spring physics',
                      icon: Icons.animation,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedElement(
                    delay: 0.9,
                    child: const GlassCard(
                      title: 'Glassmorphism',
                      subtitle: 'BackdropFilter & shaders',
                      icon: Icons.blur_on,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _buildAnimatedElement(
        delay: 1.1,
        child: FloatingActionButton(
          onPressed: () {
            _uiController.reset();
            _uiController.forward();
          },
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF0A0E21),
          child: const Icon(Icons.refresh),
        ),
      ),
    );
  }

  Widget _buildAnimatedElement({required double delay, required Widget child}) {
    final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _uiController,
        curve: Interval(delay, min(1.0, delay + 0.4), curve: Curves.easeOutCubic),
      ),
    );

    final slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _uiController,
        curve: Interval(delay, min(1.0, delay + 0.4), curve: Curves.easeOutBack),
      ),
    );

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: child,
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const GlassCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: -5,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 32),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuroraPainter extends CustomPainter {
  final double animationValue;

  AuroraPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Create organic, moving gradient blobs
    final t = animationValue * 2 * pi;

    _drawBlob(
      canvas,
      size,
      paint,
      color: const Color(0xFF6C22A6).withOpacity(0.6),
      center: Offset(
        size.width * (0.5 + 0.3 * cos(t)),
        size.height * (0.3 + 0.2 * sin(t * 1.5)),
      ),
      radius: size.width * 0.7,
    );

    _drawBlob(
      canvas,
      size,
      paint,
      color: const Color(0xFF0F6292).withOpacity(0.5),
      center: Offset(
        size.width * (0.2 + 0.4 * sin(t * 0.8)),
        size.height * (0.7 + 0.3 * cos(t * 1.2)),
      ),
      radius: size.width * 0.8,
    );

    _drawBlob(
      canvas,
      size,
      paint,
      color: const Color(0xFF16FF00).withOpacity(0.15),
      center: Offset(
        size.width * (0.8 + 0.2 * cos(t * 1.3)),
        size.height * (0.8 + 0.2 * sin(t * 0.9)),
      ),
      radius: size.width * 0.6,
    );

    // Overlay a dark noise/gradient to blend everything
    final overlayGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        const Color(0xFF0A0E21).withOpacity(0.3),
        const Color(0xFF0A0E21).withOpacity(0.9),
      ],
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..shader = overlayGradient,
    );
  }

  void _drawBlob(
    Canvas canvas,
    Size size,
    Paint paint, {
    required Color color,
    required Offset center,
    required double radius,
  }) {
    paint.shader = ui.Gradient.radial(
      center,
      radius,
      [color, color.withOpacity(0.0)],
      [0.0, 1.0],
    );
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant AuroraPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
