import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:styx/components/card.dart';
import 'package:styx/components/list.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .topLeft,
      margin: EdgeInsets.only(top: 50),
      child: Column(children: [ContinueReading(), ReadingHistory()]),
    );
  }
}

//These are sections in the home page of the app - Styx

class ContinueReading extends StatelessWidget {
  const ContinueReading({super.key});

  @override
  Widget build(BuildContext context) {
    final typography = context.theme.typography;
    return Container(
      alignment: .topLeft,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Continue Reading',
            style: typography.display.xl.copyWith(
              fontWeight: FontWeight.w400,
              color: context.theme.colors.mutedForeground,
            ),
          ),
          SizedBox(child: BookList()),
        ],
      ),
    );
  }
}

class ReadingHistory extends StatelessWidget {
  const ReadingHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final typography = context.theme.typography;
    return Container(
      alignment: .topLeft,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Reading history',
            style: typography.display.xl.copyWith(
              fontWeight: FontWeight.w400,
              color: context.theme.colors.mutedForeground,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: .horizontal,
            child: Row(
              spacing: 12.0,
              children: [BookCard(), BookCard(), BookCard()],
            ),
          ),
        ],
      ),
    );
  }
}
