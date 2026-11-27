import 'package:flutter/material.dart';

class ChartBarDatum {
  final String label;
  final double value;
  final Color? color;

  const ChartBarDatum({
    required this.label,
    required this.value,
    this.color,
  });
}

class ChartSliceDatum {
  final String label;
  final double value;
  final Color color;

  const ChartSliceDatum({
    required this.label,
    required this.value,
    required this.color,
  });
}

class ChartStrings {
  final String emptyLabel;
  final String totalLabel;

  const ChartStrings({
    this.emptyLabel = 'No data yet',
    this.totalLabel = 'Total',
  });

  const ChartStrings.bn({
    this.emptyLabel = 'এখনো কোনো ডেটা নেই',
    this.totalLabel = 'মোট',
  });
}
