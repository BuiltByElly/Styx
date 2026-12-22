import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key});

  @override
  Widget build(BuildContext context) => MediaCard(
    image: Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: const AssetImage('lib/assets/images/example.webp'),
          fit: .cover,
        ),
        borderRadius: context.theme.style.borderRadius.sm,
      ),
      height: 200,
      width: 150,
    ),
    title: 'Percy Jackson and the Olympians',
    progress: 0.65,
    width: 150,
  );
}

class MediaCard extends StatelessWidget {
  final Widget image;
  final String title;

  final double progress;

  final double? width;
  const MediaCard({
    required this.image,
    required this.title,
    this.progress = 0,
    this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final style = context.theme.cardStyle;
    final titleStyle = style.subtitleTextStyle.copyWith(
      height: style.subtitleTextStyle.height ?? 1.2,
    );
    final titleLineHeight = (titleStyle.fontSize ?? 14) * titleStyle.height!;
    return FCard(
      style: style.copyWith(
        decoration: .boxDelta(
          border: BoxBorder.all(width: 0.0),
          color: context.theme.colors.barrier,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(7),
        child: SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: .center,
            children: [
              Stack(
                children: [
                  image,
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: context.theme.colors.card,
                        shape: .circle,
                      ),
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: Stack(
                          alignment: .center,
                          children: [
                            CircularProgressIndicator(
                              value: progress.clamp(0, 1),
                              strokeWidth: 2.5,
                              backgroundColor: context.theme.colors.border,
                              valueColor: AlwaysStoppedAnimation(
                                context.theme.colors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 5),
              SizedBox(
                height: titleLineHeight * 2,
                child: Text(
                  title,
                  style: titleStyle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
