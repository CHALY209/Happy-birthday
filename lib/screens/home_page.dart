import 'package:flutter/material.dart';
import 'dart:math' as math;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  // Friend's name to personalize the page
  final String friendName = 'Khoen Samrith';
  late AnimationController _fadeController;
  late AnimationController _floatController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _floatAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    _pulseController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _floatAnimation = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
    _pulseAnimation = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.1),
              theme.colorScheme.secondary.withValues(alpha: 0.05),
              theme.colorScheme.tertiary.withValues(alpha: 0.1),
            ],
          ),
        ),
        child: Stack(
          children: [
            _buildYearsBackdrop(),
            _buildFloatingElements(size),
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        const SizedBox(height: 60),
                        _buildMainTitle(theme),
                        const SizedBox(height: 80),
                        _buildAgeCard(theme),
                        const SizedBox(height: 60),
                        _buildBirthdayInfo(theme),
                        const SizedBox(height: 60),
                        _buildWishesSection(theme),
                        const SizedBox(height: 80),
                        _buildFooter(theme),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYearsBackdrop() {
    final theme = Theme.of(context);
    return Positioned.fill(
      child: IgnorePointer(
        ignoring: true,
        child: AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _pulseAnimation.value,
              child: Stack(
                children: [
                  // Center giant "15"
                  Align(
                    alignment: Alignment.center,
                    child: Opacity(
                      opacity: 0.06,
                      child: Text(
                        '15',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.displayLarge?.copyWith(
                          fontSize: 260,
                          height: 1,
                          color: theme.colorScheme.primary,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                  // Top-right "YEARS"
                  Align(
                    alignment: const Alignment(0.8, -0.85),
                    child: Transform.rotate(
                      angle: -0.2,
                      child: Opacity(
                        opacity: 0.05,
                        child: Text(
                          'YEARS',
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontSize: 120,
                            letterSpacing: 12,
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Bottom-left decorative 15
                  Align(
                    alignment: const Alignment(-0.9, 0.9),
                    child: Transform.rotate(
                      angle: 0.18,
                      child: Opacity(
                        opacity: 0.05,
                        child: Text(
                          '15',
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontSize: 140,
                            color: theme.colorScheme.tertiary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFloatingElements(Size size) {
    return Stack(
      children: List.generate(15, (index) {
        final random = math.Random(index);
        final left = random.nextDouble() * size.width;
        final top = random.nextDouble() * size.height;
        final delay = random.nextInt(5);
        
        return Positioned(
          left: left,
          top: top,
          child: AnimatedBuilder(
            animation: _floatAnimation,
            builder: (context, child) => Transform.translate(
              offset: Offset(0, _floatAnimation.value + (delay * 2)),
              child: child,
            ),
            child: Icon(
              index % 4 == 0 ? Icons.star : index % 4 == 1 ? Icons.favorite : index % 4 == 2 ? Icons.cake : Icons.celebration,
              size: 20 + random.nextDouble() * 20,
              color: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
                Theme.of(context).colorScheme.tertiary,
              ][index % 3].withValues(alpha: 0.15),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildMainTitle(ThemeData theme) {
    return Column(
      children: [
        Text(
          'Happy Birthday to you ' + friendName + '!',
          style: theme.textTheme.displayMedium?.copyWith(
            color: theme.colorScheme.primary,
            letterSpacing: 2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Container(
          height: 3,
          width: 120,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [theme.colorScheme.primary, theme.colorScheme.secondary]),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'I wish you have the good day',
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildAgeCard(ThemeData theme) {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, _floatAnimation.value * 0.5),
        child: child,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 56),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: 0.2),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(Icons.cake_outlined, size: 64, color: theme.colorScheme.secondary),
            const SizedBox(height: 24),
            Text('Turning', style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6), letterSpacing: 3)),
            const SizedBox(height: 12),
            Text('15', style: theme.textTheme.displayLarge?.copyWith(color: theme.colorScheme.primary, fontSize: 96, height: 1)),
            const SizedBox(height: 12),
            Text('Years Young', style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6), letterSpacing: 3)),
          ],
        ),
      ),
    );
  }

  Widget _buildBirthdayInfo(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.2), width: 2),
      ),
      child: Column(
        children: [
          Icon(Icons.celebration_outlined, size: 48, color: theme.colorScheme.tertiary),
          const SizedBox(height: 24),
          Text('Born in October 2010', style: theme.textTheme.headlineMedium?.copyWith(color: theme.colorScheme.onSurface)),
          const SizedBox(height: 16),
          Text(
            'Happy 15th, ' + friendName + '! Celebrating 15 wonderful years of life, laughter, and memories.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildWishesSection(ThemeData theme) {
    final wishes = [
      {'icon': Icons.favorite, 'text': 'May your day be filled with joy and laughter'},
      {'icon': Icons.stars, 'text': 'Wishing you endless happiness ahead'},
      {'icon': Icons.emoji_emotions, 'text': 'Celebrate this special milestone!'},
      {'icon': Icons.card_giftcard, 'text': 'Here\'s to another amazing year'},
    ];

    return Column(
      children: [
        Text(
          'Birthday Wishes for ' + friendName,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: theme.colorScheme.primary,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 40),
        ...wishes.map((wish) => Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: _buildWishCard(theme, wish['icon'] as IconData, wish['text'] as String),
        )),
      ],
    );
  }

  Widget _buildWishCard(ThemeData theme, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.colorScheme.primary.withValues(alpha: 0.05), theme.colorScheme.secondary.withValues(alpha: 0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 32),
          const SizedBox(width: 20),
          Expanded(child: Text(text, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5))),
        ],
      ),
    );
  }

  Widget _buildFooter(ThemeData theme) {
    return Column(
      children: [
        Icon(Icons.favorite, color: theme.colorScheme.secondary, size: 40),
        const SizedBox(height: 16),
        Text('Made with love', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6), letterSpacing: 2)),
      ],
    );
  }
}
