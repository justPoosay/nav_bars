import 'package:flutter/material.dart';
import 'package:nav_bars/classses/post_class.dart';

class CustomCardWidget extends StatelessWidget {
  final Post post;
  final bool isSaved;
  final VoidCallback? onSaveToggle;
  final VoidCallback? onDeletePressed;

  const CustomCardWidget({
    super.key,
    required this.post,
    this.isSaved = false,
    this.onSaveToggle,
    this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left side colored icon strip
            Container(
              width: 90,
              decoration: BoxDecoration(
                color: post.iconColor.withValues(alpha: 0.15),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(post.icon, color: post.iconColor, size: 36),
                ),
              ),
            ),
            // Right side content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            post.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                        if (onSaveToggle != null || onDeletePressed != null) ...[
                          const SizedBox(width: 8),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (onSaveToggle != null)
                                InkWell(
                                  onTap: onSaveToggle,
                                  child: Icon(
                                    isSaved ? Icons.bookmark : Icons.bookmark_border,
                                    color: isSaved
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.6),
                                    size: 24,
                                  ),
                                ),
                              if (onSaveToggle != null && onDeletePressed != null)
                                const SizedBox(height: 12),
                              if (onDeletePressed != null)
                                InkWell(
                                  onTap: onDeletePressed,
                                  child: Icon(
                                    Icons.delete_outline,
                                    color: Theme.of(context).colorScheme.error,
                                    size: 24,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      post.subtitle,
                      style: TextStyle(
                        height: 1.4, 
                        fontSize: 15,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
