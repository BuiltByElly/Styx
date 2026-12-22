import 'package:forui_phosphor/forui_phosphor.dart';
import 'package:material_ui/material_ui.dart';

import 'package:forui/forui.dart';
import 'package:styx/theme/theme.dart';

import './home/main.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = mainTheme;

    return MaterialApp(
      supportedLocales: FLocalizations.supportedLocales,

      localizationsDelegates: [...FLocalizations.localizationsDelegates],
      theme: theme.toApproximateMaterialTheme(),
      builder: (context, child) => FTheme(
        data: theme,
        child: FToaster(child: FTooltipGroup(child: child!)),
      ),
      home: FScaffold(
        child: SingleChildScrollView(
          child: Column(children: [MainAppHeader(), Home()]),
        ),
      ),
    );
  }
}

class MainAppHeader extends StatefulWidget {
  const MainAppHeader({super.key});

  @override
  State<MainAppHeader> createState() => _MainAppHeaderState();
}

class _MainAppHeaderState extends State<MainAppHeader> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) => FHeader(
    title: Row(
      children: [
        const Text('Styx', style: TextStyle(fontSize: 40, letterSpacing: -2.5)),
        Container(
          width: 10,
          height: 10,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: context.theme.colors.primary,
            borderRadius: .circular(100.0),
          ),
        ),
      ],
    ),
    style: const .delta(
      padding: .value(EdgeInsets.only(left: 10, right: 10, top: 20, bottom: 0)),
    ),
    suffixes: [
      FButton.icon(
        onPress: () => {},
        variant: .outline,
        size: .sm,
        child: Icon(FPhosphorIcons.gearSix),
      ),
    ],
  );
}

// suffixes: [
//   Container(
//     width: 104,
//     height: 44,
//     padding: const EdgeInsets.all(3),
//     decoration: BoxDecoration(
//       color: mainColors.secondary,
//       borderRadius: BorderRadius.circular(10),
//     ),
//     child: LayoutBuilder(
//       builder: (context, constraints) {
//         final itemWidth = constraints.maxWidth / 2;
//
//         return Stack(
//           children: [
//             // Animated selection indicator
//             AnimatedPositioned(
//               duration: const Duration(milliseconds: 250),
//               curve: Curves.easeOut,
//               left: selectedIndex * itemWidth,
//               top: 0,
//               bottom: 0,
//               width: itemWidth,
//               child: DecoratedBox(
//                 decoration: BoxDecoration(
//                   color: mainColors.primary,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//
//             // Icon buttons
//             Row(
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => setState(() => selectedIndex = 0),
//                     child: Center(
//                       child: Icon(
//                         FPhosphorIcons.squaresFour,
//                         color: selectedIndex == 0
//                             ? mainColors.primaryForeground
//                             : mainColors.foreground,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => setState(() => selectedIndex = 1),
//                     child: Center(
//                       child: Icon(
//                         FPhosphorIcons.listBullets,
//                         color: selectedIndex == 1
//                             ? mainColors.primaryForeground
//                             : mainColors.foreground,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         );
//       },
//     ),
//   ),
// ],
