import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../viewmodels/home_viewmodel.dart';

class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.columns,
    required this.cards,
    super.key,
  });

  final int columns;
  final List<DashboardCardData> cards;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = _resolveColumns(constraints.maxWidth);
        return GridView.builder(
          padding: const EdgeInsets.only(bottom: 16),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final card = cards[index];
            return _DashboardCard(card: card);
          },
        );
      },
    );
  }

  int _resolveColumns(double width) {
    if (width < 600) {
      return 1;
    } else if (width < 960) {
      return math.min(2, columns);
    }
    return math.max(3, math.min(columns, 3));
  }
}

class _DashboardCard extends StatelessWidget {
  // ignore: use_super_parameters
  const _DashboardCard({required this.card, Key? key}) : super(key: key);

  final DashboardCardData card;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = card.color.withAlpha(31);
    final borderColor = card.color.withAlpha(76);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(card.icon, size: 28, color: card.color),
          const SizedBox(height: 12),
          Text(
            card.title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            card.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
