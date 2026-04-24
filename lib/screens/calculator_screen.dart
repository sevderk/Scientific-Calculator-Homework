import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/calculator_controller.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Button model
// ─────────────────────────────────────────────────────────────────────────────
enum CalcButtonType { number, operator, scientific, utility, clear, equals }

class CalcButtonData {
  final String label;
  final CalcButtonType type;
  final int flex;
  const CalcButtonData(this.label, this.type, {this.flex = 1});
}

const List<List<CalcButtonData>> _kRows = [
  [
    CalcButtonData('sin', CalcButtonType.scientific),
    CalcButtonData('cos', CalcButtonType.scientific),
    CalcButtonData('tan', CalcButtonType.scientific),
    CalcButtonData('log', CalcButtonType.scientific),
  ],
  [
    CalcButtonData('√',  CalcButtonType.scientific),
    CalcButtonData('^',  CalcButtonType.scientific),
    CalcButtonData('(',  CalcButtonType.utility),
    CalcButtonData(')',  CalcButtonType.utility),
  ],
  [
    CalcButtonData('C',  CalcButtonType.clear),
    CalcButtonData('⌫',  CalcButtonType.utility),
    CalcButtonData('%',  CalcButtonType.operator),
    CalcButtonData('÷',  CalcButtonType.operator),
  ],
  [
    CalcButtonData('7',  CalcButtonType.number),
    CalcButtonData('8',  CalcButtonType.number),
    CalcButtonData('9',  CalcButtonType.number),
    CalcButtonData('×',  CalcButtonType.operator),
  ],
  [
    CalcButtonData('4',  CalcButtonType.number),
    CalcButtonData('5',  CalcButtonType.number),
    CalcButtonData('6',  CalcButtonType.number),
    CalcButtonData('−',  CalcButtonType.operator),
  ],
  [
    CalcButtonData('1',  CalcButtonType.number),
    CalcButtonData('2',  CalcButtonType.number),
    CalcButtonData('3',  CalcButtonType.number),
    CalcButtonData('+',  CalcButtonType.operator),
  ],
  [
    CalcButtonData('0',  CalcButtonType.number, flex: 2),
    CalcButtonData('.',  CalcButtonType.number),
    CalcButtonData('=',  CalcButtonType.equals),
  ],
];

// ─────────────────────────────────────────────────────────────────────────────
// CalculatorScreen
// ─────────────────────────────────────────────────────────────────────────────
class CalculatorScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final bool isDark;
  const CalculatorScreen({
    super.key,
    required this.onThemeToggle,
    required this.isDark,
  });

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _ctrl = CalculatorController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: _buildAppBar(theme),
      body: ListenableBuilder(
        listenable: _ctrl,
        builder: (_, __) => SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(flex: 28, child: _DisplayPanel(ctrl: _ctrl)),
              Expanded(flex: 72, child: _ButtonGrid(rows: _kRows, ctrl: _ctrl)),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    final cs = theme.colorScheme;
    return AppBar(
      title: Text('Calculator', style: theme.textTheme.titleLarge),
      actions: [
        // DEG / RAD toggle chip
        ListenableBuilder(
          listenable: _ctrl,
          builder: (_, __) => GestureDetector(
            onTap: _ctrl.toggleDegRad,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: _ctrl.isDegMode
                    ? cs.primaryContainer
                    : cs.tertiaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _ctrl.isDegMode ? 'DEG' : 'RAD',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: _ctrl.isDegMode
                      ? cs.onPrimaryContainer
                      : cs.onTertiaryContainer,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Light / dark toggle
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, anim) => RotationTransition(
            turns: Tween(begin: 0.75, end: 1.0).animate(anim),
            child: FadeTransition(opacity: anim, child: child),
          ),
          child: IconButton(
            key: ValueKey(widget.isDark),
            icon: Icon(
              widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: cs.onSurfaceVariant,
            ),
            onPressed: widget.onThemeToggle,
          ),
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Display panel
// ─────────────────────────────────────────────────────────────────────────────
class _DisplayPanel extends StatelessWidget {
  final CalculatorController ctrl;
  const _DisplayPanel({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs    = theme.colorScheme;

    final Color resultColor = ctrl.hasError
        ? cs.error
        : cs.onSurface;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft:  Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: cs.shadow.withOpacity(0.07),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Expression
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              ctrl.expression.isEmpty ? ' ' : ctrl.expression,
              style: theme.textTheme.titleMedium?.copyWith(
                color: cs.onSurfaceVariant,
                fontSize: 19,
              ),
              maxLines: 1,
            ),
          ),
          const SizedBox(height: 6),
          // Result / Error
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 150),
              style: theme.textTheme.displaySmall!.copyWith(
                color: resultColor,
                fontWeight: FontWeight.w300,
                fontSize: 54,
                letterSpacing: -2,
              ),
              child: Text(ctrl.displayResult, maxLines: 1),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Button grid
// ─────────────────────────────────────────────────────────────────────────────
class _ButtonGrid extends StatelessWidget {
  final List<List<CalcButtonData>> rows;
  final CalculatorController ctrl;
  const _ButtonGrid({required this.rows, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    const gap = 10.0;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      child: Column(
        children: List.generate(rows.length, (ri) {
          final isLast = ri == rows.length - 1;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : gap),
              child: Row(children: _buildRow(rows[ri], gap)),
            ),
          );
        }),
      ),
    );
  }

  List<Widget> _buildRow(List<CalcButtonData> buttons, double gap) {
    final widgets = <Widget>[];
    for (int i = 0; i < buttons.length; i++) {
      if (i > 0) widgets.add(SizedBox(width: gap));
      widgets.add(Expanded(
        flex: buttons[i].flex,
        child: _CalcButton(data: buttons[i], ctrl: ctrl),
      ));
    }
    return widgets;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Individual button
// ─────────────────────────────────────────────────────────────────────────────
class _CalcButton extends StatefulWidget {
  final CalcButtonData data;
  final CalculatorController ctrl;
  const _CalcButton({required this.data, required this.ctrl});

  @override
  State<_CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<_CalcButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _anim  = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
      reverseDuration: const Duration(milliseconds: 220),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.91).animate(
      CurvedAnimation(parent: _anim, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() { _anim.dispose(); super.dispose(); }

  void _down(_)  { _anim.forward(); }
  void _up(_)    { _anim.reverse(); }
  void _cancel() { _anim.reverse(); }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final (:bg, :fg) = _resolveColors(widget.data.type, cs);

    final isSci    = widget.data.type == CalcButtonType.scientific;
    final isNum    = widget.data.type == CalcButtonType.number;
    final isEquals = widget.data.type == CalcButtonType.equals;

    return AnimatedBuilder(
      animation: _scale,
      builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
      child: GestureDetector(
        onTapDown:   _down,
        onTapUp:     _up,
        onTapCancel: _cancel,
        onTap: () {
          HapticFeedback.lightImpact();
          widget.ctrl.onButtonPressed(widget.data.label);
        },
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              if (!isNum)
                BoxShadow(
                  color: bg.withOpacity(0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              BoxShadow(
                color: cs.shadow.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: isEquals
                  ? Icon(Icons.drag_handle_rounded, color: fg, size: 28)
                  : Text(
                      widget.data.label,
                      style: TextStyle(
                        color: fg,
                        fontFamily: 'Outfit',
                        fontSize: isSci ? 15 : 24,
                        fontWeight: isSci
                            ? FontWeight.w500
                            : isNum
                                ? FontWeight.w400
                                : FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  static ({Color bg, Color fg}) _resolveColors(
      CalcButtonType type, ColorScheme cs) {
    final dark = cs.brightness == Brightness.dark;
    return switch (type) {
      CalcButtonType.number     => (bg: cs.surfaceContainerHighest, fg: cs.onSurface),
      CalcButtonType.operator   => (bg: cs.tertiaryContainer,       fg: cs.onTertiaryContainer),
      CalcButtonType.scientific => (bg: cs.primaryContainer,        fg: cs.onPrimaryContainer),
      CalcButtonType.utility    => (bg: cs.surfaceContainerHighest, fg: cs.onSurfaceVariant),
      CalcButtonType.clear      => (
          bg: dark ? const Color(0xFF4A2828) : const Color(0xFFEDD5D5),
          fg: dark ? const Color(0xFFD4A0A0) : const Color(0xFF8B3A3A),
        ),
      CalcButtonType.equals     => (bg: cs.secondary, fg: cs.onSecondary),
    };
  }
}
