import 'package:material_ui/material_ui.dart';

import 'package:forui/forui.dart';

import './home/main.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = FTheme.neutral.dark.touch;

    return MaterialApp(
      supportedLocales: FLocalizations.supportedLocales,

      localizationsDelegates: [...FLocalizations.localizationsDelegates],
      theme: theme.toApproximateMaterialTheme(),
      builder: (context, child) => FTheme(
        data: theme,
        child: FToaster(child: FTooltipGroup(child: child!)),
      ),
      home: FScaffold(
        header: FHeader(
          title: Text(
            'Styx',

            style: const TextStyle(
              fontSize: 50.0,
              fontFamily: "CalSans",
              fontWeight: FontWeight(700),
            ),
          ),
        ),
        child: Home(),
      ),
    );
  }
}
