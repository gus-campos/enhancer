import 'package:flutter/material.dart';

class StatsPager extends StatelessWidget {
  final PageController controller;
  final List<Widget> statsSliders;
  final int itemsPerPage;
  final ValueChanged<int>? onPageChanged;

  const StatsPager({
    super.key,
    required this.controller,
    required this.statsSliders,
    required this.itemsPerPage,
    this.onPageChanged
  });

  int get pagesAmount => (statsSliders.length / itemsPerPage).ceil();

  List<List<Widget>> get pageSlidersSet => List.generate(pagesAmount, (index) {
    return statsSliders.sublist(
      index * itemsPerPage,
      ((index + 1) * itemsPerPage).clamp(0, statsSliders.length),
    );
  });

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: controller,
      physics: const NeverScrollableScrollPhysics(),
      onPageChanged: onPageChanged,
      children: pageSlidersSet.map((sliderSet) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: sliderSet.asMap().entries.expand((entry) {
            final isLastStat = entry.key == sliderSet.length - 1;
            return [entry.value, if (!isLastStat) Divider()];
          }).toList(),
        );
      }).toList(),
    );
  }
}
