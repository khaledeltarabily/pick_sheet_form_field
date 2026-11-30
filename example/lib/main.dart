import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pick_sheet_form_field/pick_sheet_form_field.dart';

void main() => runApp(const ExampleApp());

const _violet = Color(0xFF6D28D9);
const _pink = Color(0xFFDB2777);
const _orange = Color(0xFFF97316);
const _lilac = Color(0xFFC4B5FD);

/// A trip planner that shows three pick sheet fields inside a form.
class ExampleApp extends StatefulWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  ThemeMode _mode = ThemeMode.light;

  // The field and sheet take their colors from the app theme. A
  // PickSheetTheme extension overrides just the ones you want.
  static ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return ThemeData(
      brightness: brightness,
      colorSchemeSeed: _violet,
      scaffoldBackgroundColor: dark
          ? const Color(0xFF130C22)
          : const Color(0xFFF7F4FF),
      extensions: [
        PickSheetTheme(
          accentColor: dark ? _lilac : _violet,
          onAccentColor: dark ? const Color(0xFF2E1065) : Colors.white,
          dragHandleColor: _pink,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _mode,
      home: ExamplePage(
        onToggleTheme: () => setState(
          () => _mode = _mode == ThemeMode.light
              ? ThemeMode.dark
              : ThemeMode.light,
        ),
      ),
    );
  }
}

/// A form for planning a trip around Egypt.
class ExamplePage extends StatefulWidget {
  /// Creates the page.
  const ExamplePage({super.key, this.onToggleTheme});

  /// Switches between the light and dark theme.
  final VoidCallback? onToggleTheme;

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  static const _cities = [
    PickSheetItem(
      value: 'Alexandria',
      label: 'Alexandria',
      subtitle: 'Mediterranean breeze and seafood',
      icon: Icons.beach_access_rounded,
    ),
    PickSheetItem(
      value: 'Aswan',
      label: 'Aswan',
      subtitle: 'Felucca sunsets on the Nile',
      icon: Icons.sailing_rounded,
    ),
    PickSheetItem(
      value: 'Cairo',
      label: 'Cairo',
      subtitle: 'Old bazaars and a thousand minarets',
      icon: Icons.mosque_rounded,
    ),
    PickSheetItem(
      value: 'Dahab',
      label: 'Dahab',
      subtitle: 'Blue Hole dives and lazy cafés',
      icon: Icons.scuba_diving_rounded,
    ),
    PickSheetItem(
      value: 'Giza',
      label: 'Giza',
      subtitle: 'The Pyramids and the Sphinx',
      icon: Icons.change_history_rounded,
    ),
    PickSheetItem(
      value: 'Luxor',
      label: 'Luxor',
      subtitle: 'Temples, tombs and balloon rides',
      icon: Icons.account_balance_rounded,
    ),
    PickSheetItem(
      value: 'Siwa',
      label: 'Siwa',
      subtitle: 'Desert oasis and salt lakes',
      icon: Icons.landscape_rounded,
    ),
  ];

  static const _interests = [
    PickSheetItem(
      value: 'History',
      label: 'History',
      icon: Icons.museum_rounded,
    ),
    PickSheetItem(
      value: 'Street food',
      label: 'Street food',
      icon: Icons.ramen_dining_rounded,
    ),
    PickSheetItem(
      value: 'Diving',
      label: 'Diving',
      icon: Icons.scuba_diving_rounded,
    ),
    PickSheetItem(
      value: 'Desert safari',
      label: 'Desert safari',
      icon: Icons.terrain_rounded,
    ),
    PickSheetItem(
      value: 'Photography',
      label: 'Photography',
      icon: Icons.photo_camera_rounded,
    ),
    PickSheetItem(
      value: 'Shopping',
      label: 'Shopping',
      icon: Icons.shopping_bag_rounded,
    ),
  ];

  static const _styles = [
    PickSheetItem(
      value: 'Backpacker',
      label: 'Backpacker',
      subtitle: 'Hostels and night trains',
      icon: Icons.backpack_rounded,
    ),
    PickSheetItem(
      value: 'Comfort',
      label: 'Comfort',
      subtitle: 'Boutique hotels and guided tours',
      icon: Icons.hotel_rounded,
    ),
    PickSheetItem(
      value: 'Luxury',
      label: 'Luxury',
      subtitle: 'Nile cruises and private drivers',
      icon: Icons.diamond_rounded,
    ),
  ];

  final _formKey = GlobalKey<FormState>();
  List<String> _selectedCities = const ['Cairo', 'Giza', 'Luxor'];
  List<String> _selectedInterests = const ['History', 'Street food'];
  List<String> _selectedStyle = const ['Comfort'];

  void _plan() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _violet,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: Text(
          '✨ Trip ready: ${_selectedCities.length} cities, '
          '${_selectedStyle.first.toLowerCase()} style',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            _Header(onToggleTheme: widget.onToggleTheme),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PickSheetFormField<String>(
                    items: _cities,
                    labelText: 'Cities',
                    initialValue: _selectedCities,
                    searchEnabled: true,
                    sheetTitle: 'Where to?',
                    sheetDescription: 'Pick every stop on your route',
                    sheetIcon: Icons.map_rounded,
                    onChanged: (v) => setState(() => _selectedCities = v),
                    validator: (v) =>
                        v!.isEmpty ? 'Pick at least one city' : null,
                  ),
                  const SizedBox(height: 20),
                  PickSheetFormField<String>(
                    items: _interests,
                    labelText: 'Interests',
                    initialValue: _selectedInterests,
                    maxSelections: 3,
                    sheetDescription: 'Choose up to 3',
                    sheetIcon: Icons.favorite_rounded,
                    onChanged: (v) => setState(() => _selectedInterests = v),
                  ),
                  const SizedBox(height: 20),
                  PickSheetFormField<String>(
                    items: _styles,
                    labelText: 'Travel style',
                    initialValue: _selectedStyle,
                    maxSelections: 1,
                    sheetDescription: 'How do you like to travel?',
                    sheetIcon: Icons.luggage_rounded,
                    onChanged: (v) => setState(() => _selectedStyle = v),
                    validator: (v) => v!.isEmpty ? 'Pick a travel style' : null,
                  ),
                  const SizedBox(height: 28),
                  _GradientButton(label: 'Plan my trip', onPressed: _plan),
                  const SizedBox(height: 24),
                  _Summary(
                    cities: _selectedCities,
                    interests: _selectedInterests,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({this.onToggleTheme});

  final VoidCallback? onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        padding: EdgeInsets.fromLTRB(
          24,
          MediaQuery.paddingOf(context).top + 28,
          24,
          32,
        ),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_violet, _pink, _orange],
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '✈︎  Trip planner',
                    style: text.labelLarge!.copyWith(color: Colors.white),
                  ),
                ),
                const Spacer(),
                _ThemeToggle(onPressed: onToggleTheme),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Plan your\nEgypt adventure',
              style: text.headlineLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pick your stops, interests and style.',
              style: text.bodyLarge!.copyWith(
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [_violet, _pink]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _pink.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.auto_awesome_rounded),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.cities, required this.interests});

  final List<String> cities;
  final List<String> interests;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final accent = PickSheetTheme.of(context).accent;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your route',
            style: text.titleMedium!.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            cities.isEmpty ? 'No stops yet' : cities.join('  →  '),
            style: text.bodyLarge!.copyWith(color: accent),
          ),
          if (interests.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Into ${interests.join(', ').toLowerCase()}',
              style: text.bodyMedium!.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle({this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return IconButton.filled(
      tooltip: dark ? 'Light mode' : 'Dark mode',
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: Colors.white.withValues(alpha: 0.2),
        foregroundColor: Colors.white,
      ),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            RotationTransition(turns: animation, child: child),
        child: Icon(
          dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          key: ValueKey(dark),
        ),
      ),
    );
  }
}
