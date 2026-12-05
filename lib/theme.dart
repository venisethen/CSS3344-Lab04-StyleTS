import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import 'models.dart';

/// Base colours for Light and Dark mode.
class AppColors {
  // Dark mode colours
  static const bg = Color(0xFF0B0B0E);
  static const surface = Color(0xFF141418);
  static const surfaceHigh = Color(0xFF1D1D23);
  static const line = Color(0x1AFFFFFF);

  // Light mode colours
  static const lightBg = Color(0xFFF7F5F8);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSurfaceHigh = Color(0xFFECE9F0);
  static const lightLine = Color(0x1A000000);

  // StyleTS brand colour
  static const brand = Color(0xFFB8A1E3);
}

const _serifFamily = 'Georgia';
const _serifFallback = ['serif', 'Noto Serif', 'Times New Roman'];

/// Text style for serif headings.
TextStyle serif(
  double size, {
  FontWeight weight = FontWeight.w700,
  FontStyle? style,
  Color? color,
  double height = 1.08,
}) => TextStyle(
  fontFamily: _serifFamily,
  fontFamilyFallback: _serifFallback,
  fontSize: size,
  fontWeight: weight,
  fontStyle: style,
  color: color,
  height: height,
  letterSpacing: -0.4,
);

/// Black or white, depending on the background colour.
Color onColor(Color c) =>
    ThemeData.estimateBrightnessForColor(c) == Brightness.dark
    ? Colors.white
    : const Color(0xFF111114);

/// Makes accent colours readable on Light or Dark backgrounds.
Color readable(Color c, {bool isDarkMode = true}) {
  if (isDarkMode) {
    return c.computeLuminance() < 0.15 ? Color.lerp(c, Colors.white, 0.4)! : c;
  }

  return c.computeLuminance() > 0.15 ? Color.lerp(c, Colors.black, 0.45)! : c;
}

/// Builds the application theme.
ThemeData appTheme(Color accent, {bool isDarkMode = true}) {
  final brightness = isDarkMode ? Brightness.dark : Brightness.light;

  final bg = isDarkMode ? AppColors.bg : AppColors.lightBg;

  final surface = isDarkMode ? AppColors.surface : AppColors.lightSurface;

  final surfaceHigh = isDarkMode
      ? AppColors.surfaceHigh
      : AppColors.lightSurfaceHigh;

  final line = isDarkMode ? AppColors.line : AppColors.lightLine;

  final foreground = isDarkMode ? Colors.white : const Color(0xFF18181C);

  final muted = isDarkMode ? Colors.white60 : Colors.black54;

  final subtle = isDarkMode ? Colors.white30 : Colors.black38;

  final on = onColor(accent);

  final accentText = readable(accent, isDarkMode: isDarkMode);

  final scheme = ColorScheme.fromSeed(seedColor: accent, brightness: brightness)
      .copyWith(
        primary: accent,
        onPrimary: on,
        surface: surface,
        onSurface: foreground,
        surfaceContainerHigh: surfaceHigh,
        surfaceContainerHighest: surfaceHigh,
        outlineVariant: line,
      );

  final field = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: line),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: bg,

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: foreground.withValues(alpha: 0.05),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: field,
      enabledBorder: field,
      focusedBorder: field.copyWith(
        borderSide: BorderSide(color: accent, width: 1.6),
      ),
      labelStyle: TextStyle(color: muted),
      floatingLabelStyle: TextStyle(
        color: accentText,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: TextStyle(color: subtle),
      prefixIconColor: muted,
      suffixIconColor: muted,
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: on,
        disabledBackgroundColor: foreground.withValues(alpha: 0.08),
        disabledForegroundColor: foreground.withValues(alpha: 0.38),
        minimumSize: const Size(64, 56),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accentText,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: accent,
      foregroundColor: on,
      shape: const StadiumBorder(),
      extendedTextStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: surfaceHigh,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: foreground.withValues(alpha: 0.24),
      modalBarrierColor: const Color(0xB3000000),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: surfaceHigh,
      contentTextStyle: TextStyle(color: foreground),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: accent,
      selectionColor: accent.withValues(alpha: 0.35),
      selectionHandleColor: accent,
    ),

    progressIndicatorTheme: ProgressIndicatorThemeData(color: accentText),
  );
}

/// An icon for each aesthetic.
IconData aestheticIcon(String id) => switch (id) {
  'grunge' => Icons.grain,
  'indie' => Icons.headphones,
  'rock_punk' => Icons.bolt,
  'soft_boy' => Icons.spa_outlined,
  'y2k' => Icons.auto_awesome,
  'dark_academia' => Icons.menu_book,
  'streetwear' => Icons.skateboarding,
  _ => Icons.checkroom,
};

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Converts an ISO date into a readable date.
String formatDate(String iso) {
  final d = DateTime.tryParse(iso);

  return d == null ? '' : '${d.day} ${_months[d.month - 1]} ${d.year}';
}

/// Converts an email address into a display name.
String displayName(String email) {
  final name = email
      .split('@')
      .first
      .split(RegExp(r'[._\-+0-9]'))
      .firstWhere((part) => part.isNotEmpty, orElse: () => email);

  if (name.isEmpty) return '';

  return name[0].toUpperCase() + name.substring(1);
}

// ======================= SHARED WIDGETS =======================

/// Background with animated aesthetic-coloured glows.
class GlowBackground extends StatelessWidget {
  const GlowBackground({
    super.key,
    required this.color,
    this.extra = const [],
    required this.child,
  });

  final Color color;
  final List<Color> extra;
  final Widget child;

  static const _spots = [
    Alignment(1.3, -0.2),
    Alignment(-1.2, 0.9),
    Alignment(1.1, 1.2),
  ];

  Widget _glow(Alignment center, Color c, double alpha, double radius) {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: center,
              radius: radius,
              colors: [
                c.withValues(alpha: alpha),
                c.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: color),
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
        builder: (context, c, child) => Stack(
          fit: StackFit.expand,
          children: [
            _glow(
              const Alignment(-1.0, -1.1),
              c ?? color,
              isDarkMode ? 0.38 : 0.20,
              1.1,
            ),
            for (var i = 0; i < extra.length && i < _spots.length; i++)
              _glow(_spots[i], extra[i], isDarkMode ? 0.2 : 0.12, 0.9),
            child!,
          ],
        ),
        child: child,
      ),
    );
  }
}

/// A frosted-glass card that supports both themes.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    this.padding = const EdgeInsets.all(20),
    required this.child,
  });

  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(28);

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: isDarkMode ? 0.06 : 0.65),
            borderRadius: radius,
            border: Border.all(
              color: isDarkMode
                  ? Colors.white.withValues(alpha: 0.10)
                  : Colors.black.withValues(alpha: 0.08),
            ),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Small spaced-out capital letters above headings.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.onSurface;

    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.2,
        color: color ?? foreground.withValues(alpha: 0.60),
      ),
    );
  }
}

/// Rounded tag showing the selected aesthetic.
class StylePill extends StatelessWidget {
  const StylePill({
    super.key,
    required this.aesthetic,
    this.onTap,
    this.trailing,
  });

  final Aesthetic aesthetic;
  final VoidCallback? onTap;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    final c = Color(aesthetic.color);

    final foreground = Theme.of(context).colorScheme.onSurface;

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final shape = StadiumBorder(
      side: BorderSide(color: c.withValues(alpha: 0.55)),
    );

    return Material(
      color: c.withValues(alpha: 0.16),
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 14, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                aestheticIcon(aesthetic.id),
                size: 16,
                color: readable(c, isDarkMode: isDarkMode),
              ),
              const SizedBox(width: 8),
              Text(
                aesthetic.name,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: foreground,
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 6),
                Icon(
                  trailing,
                  size: 16,
                  color: foreground.withValues(alpha: 0.60),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Red message box for errors.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: cs.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.error.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: cs.error, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: cs.error, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}
