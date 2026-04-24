import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AppTheme
///
/// Defines the complete visual language for the Scientific Calculator.
/// Both themes share a common set of pastel-derived colour tokens so that
/// the UI looks cohesive regardless of the active brightness.
/// ─────────────────────────────────────────────────────────────────────────────
abstract class AppTheme {
  // ── Light palette ──────────────────────────────────────────────────────────
  // Inspired by morning mist: ivory whites, soft lavender accents,
  // and gentle sage highlights.
  static const Color _lightBackground   = Color(0xFFF5F4F8); // near-white lavender tint
  static const Color _lightSurface      = Color(0xFFFFFFFF);
  static const Color _lightSurfaceAlt   = Color(0xFFEDEBF5); // button well background
  static const Color _lightAccent       = Color(0xFF9B89D4); // soft lavender-violet
  static const Color _lightAccentSoft   = Color(0xFFD4CCF0); // tinted accent for panels
  static const Color _lightOperator     = Color(0xFFB8A9E0); // operator buttons
  static const Color _lightSpecial      = Color(0xFFA8C5B5); // equals / primary action (sage)
  static const Color _lightOnPrimary    = Color(0xFFFFFFFF);
  static const Color _lightOnBackground = Color(0xFF2A2438); // near-black with warm tint
  static const Color _lightOnSurface    = Color(0xFF4A4258); // secondary text
  static const Color _lightDivider      = Color(0xFFE0DCF0);

  // ── Dark palette ───────────────────────────────────────────────────────────
  // Inspired by deep twilight: deep indigo bases, muted rose accents,
  // and luminous mint highlights.
  static const Color _darkBackground    = Color(0xFF13111C); // deep space indigo
  static const Color _darkSurface       = Color(0xFF1E1B2E); // card / display surface
  static const Color _darkSurfaceAlt    = Color(0xFF252236); // button well background
  static const Color _darkAccent        = Color(0xFFAA97E8); // soft periwinkle
  static const Color _darkAccentSoft    = Color(0xFF312D4D); // tinted accent for panels
  static const Color _darkOperator      = Color(0xFF7B6FB5); // operator buttons
  static const Color _darkSpecial       = Color(0xFF6DB89E); // equals / primary action (mint)
  static const Color _darkOnPrimary     = Color(0xFFFFFFFF);
  static const Color _darkOnBackground  = Color(0xFFEDE8FF); // near-white with cool tint
  static const Color _darkOnSurface     = Color(0xFFABA5C8); // secondary text
  static const Color _darkDivider       = Color(0xFF2E2A45);

  // ─────────────────────────────────────────────────────────────────────────
  // Light theme
  // ─────────────────────────────────────────────────────────────────────────
  static ThemeData lightTheme(TextTheme baseTextTheme) {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary:          _lightAccent,
      onPrimary:        _lightOnPrimary,
      primaryContainer: _lightAccentSoft,
      onPrimaryContainer: _lightOnBackground,
      secondary:        _lightSpecial,
      onSecondary:      _lightOnPrimary,
      secondaryContainer: const Color(0xFFCCE8DE),
      onSecondaryContainer: _lightOnBackground,
      tertiary:         _lightOperator,
      onTertiary:       _lightOnPrimary,
      tertiaryContainer: const Color(0xFFE8E3F5),
      onTertiaryContainer: _lightOnBackground,
      surface:          _lightSurface,
      onSurface:        _lightOnBackground,
      surfaceContainerHighest: _lightSurfaceAlt,
      onSurfaceVariant: _lightOnSurface,
      error:            const Color(0xFFE07070),
      onError:          _lightOnPrimary,
      outline:          _lightDivider,
      shadow:           const Color(0x18000000),
      scrim:            const Color(0x52000000),
      inverseSurface:   _darkSurface,
      onInverseSurface: _darkOnBackground,
      inversePrimary:   _darkAccent,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackground: _lightBackground,
      baseTextTheme: baseTextTheme,
      onBackground: _lightOnBackground,
      onSurface: _lightOnSurface,
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Dark theme
  // ─────────────────────────────────────────────────────────────────────────
  static ThemeData darkTheme(TextTheme baseTextTheme) {
    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary:          _darkAccent,
      onPrimary:        _darkOnPrimary,
      primaryContainer: _darkAccentSoft,
      onPrimaryContainer: _darkOnBackground,
      secondary:        _darkSpecial,
      onSecondary:      _darkOnPrimary,
      secondaryContainer: const Color(0xFF1E4035),
      onSecondaryContainer: _darkOnBackground,
      tertiary:         _darkOperator,
      onTertiary:       _darkOnPrimary,
      tertiaryContainer: const Color(0xFF2E2A45),
      onTertiaryContainer: _darkOnBackground,
      surface:          _darkSurface,
      onSurface:        _darkOnBackground,
      surfaceContainerHighest: _darkSurfaceAlt,
      onSurfaceVariant: _darkOnSurface,
      error:            const Color(0xFFCF8080),
      onError:          _darkOnPrimary,
      outline:          _darkDivider,
      shadow:           const Color(0x40000000),
      scrim:            const Color(0x70000000),
      inverseSurface:   _lightSurface,
      onInverseSurface: _lightOnBackground,
      inversePrimary:   _lightAccent,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackground: _darkBackground,
      baseTextTheme: baseTextTheme,
      onBackground: _darkOnBackground,
      onSurface: _darkOnSurface,
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Shared ThemeData builder
  // ─────────────────────────────────────────────────────────────────────────
  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required TextTheme baseTextTheme,
    required Color onBackground,
    required Color onSurface,
  }) {
    // Apply our colour palette to every text style.
    final textTheme = baseTextTheme.copyWith(
      displayLarge:  baseTextTheme.displayLarge?.copyWith(color: onBackground, fontWeight: FontWeight.w300, letterSpacing: -1.5),
      displayMedium: baseTextTheme.displayMedium?.copyWith(color: onBackground, fontWeight: FontWeight.w300, letterSpacing: -0.5),
      displaySmall:  baseTextTheme.displaySmall?.copyWith(color: onBackground, fontWeight: FontWeight.w400),
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(color: onBackground, fontWeight: FontWeight.w300, letterSpacing: -1.0),
      headlineMedium:baseTextTheme.headlineMedium?.copyWith(color: onBackground, fontWeight: FontWeight.w400),
      headlineSmall: baseTextTheme.headlineSmall?.copyWith(color: onBackground, fontWeight: FontWeight.w500),
      titleLarge:    baseTextTheme.titleLarge?.copyWith(color: onBackground, fontWeight: FontWeight.w500, letterSpacing: 0.15),
      titleMedium:   baseTextTheme.titleMedium?.copyWith(color: onSurface,    fontWeight: FontWeight.w500, letterSpacing: 0.10),
      titleSmall:    baseTextTheme.titleSmall?.copyWith(color: onSurface,     fontWeight: FontWeight.w500, letterSpacing: 0.10),
      bodyLarge:     baseTextTheme.bodyLarge?.copyWith(color: onBackground,   fontWeight: FontWeight.w400, letterSpacing: 0.5),
      bodyMedium:    baseTextTheme.bodyMedium?.copyWith(color: onSurface,     fontWeight: FontWeight.w400, letterSpacing: 0.25),
      bodySmall:     baseTextTheme.bodySmall?.copyWith(color: onSurface,      fontWeight: FontWeight.w400, letterSpacing: 0.4),
      labelLarge:    baseTextTheme.labelLarge?.copyWith(color: onBackground,  fontWeight: FontWeight.w600, letterSpacing: 1.25),
      labelMedium:   baseTextTheme.labelMedium?.copyWith(color: onSurface,    fontWeight: FontWeight.w500, letterSpacing: 1.0),
      labelSmall:    baseTextTheme.labelSmall?.copyWith(color: onSurface,     fontWeight: FontWeight.w500, letterSpacing: 1.5),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      primaryTextTheme: textTheme,

      // ── AppBar ────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: onBackground,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: onBackground,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: onBackground, size: 22),
      ),

      // ── Card ─────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        shadowColor: colorScheme.shadow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        margin: EdgeInsets.zero,
      ),

      // ── Divider ───────────────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: colorScheme.outline,
        thickness: 0.5,
        space: 0,
      ),

      // ── Icon ─────────────────────────────────────────────────────────────
      iconTheme: IconThemeData(color: onSurface, size: 22),

      // ── Elevated button (placeholder, not used for calculator buttons) ────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// AppColors – convenient static accessors for custom tokens not in ColorScheme.
/// Use these throughout the widget tree instead of hardcoded hex values.
/// ─────────────────────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  /// The background fill used for the number button group.
  static Color buttonWell(BuildContext context) =>
      Theme.of(context).colorScheme.surfaceContainerHighest;

  /// Accent tint used for operator buttons (÷ × − +).
  static Color operator_(BuildContext context) =>
      Theme.of(context).colorScheme.tertiary;

  /// Accent used for the equals button and primary actions.
  static Color special(BuildContext context) =>
      Theme.of(context).colorScheme.secondary;

  /// Muted pastel used for scientific-function buttons (sin, cos, …).
  static Color scientific(BuildContext context) =>
      Theme.of(context).colorScheme.primaryContainer;

  /// Label colour on a scientific button.
  static Color scientificLabel(BuildContext context) =>
      Theme.of(context).colorScheme.onPrimaryContainer;

  /// Display panel gradient start (slightly lighter than surface).
  static Color displayStart(BuildContext context) {
    final s = Theme.of(context).colorScheme.surface;
    return s;
  }

  /// Display panel gradient end.
  static Color displayEnd(BuildContext context) =>
      Theme.of(context).colorScheme.surfaceContainerHighest;
}
