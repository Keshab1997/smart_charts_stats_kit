# smart_charts_stats_kit

Zero-dependency pure-Dart `CustomPainter` charts for Flutter dashboards — bar, donut, sparkline, progress ring — with Indian-style compact currency and বাংলা digits:

- **Zero dependencies** — no `fl_chart`, no SVG, nothing but Flutter; tiny APK impact
- **4 dashboard essentials** — `SmartBarChart`, `SmartDonutChart` (with center total), `SmartTrendSparkline`, `SmartProgressRing`
- **Indian number formatting** — `ChartValueFormatter.compactCurrency`: `₹1.2L`, `₹3.4Cr`, `₹5.6K` — and in বাংলা: `₹১.২লাখ`, `₹৩.৪কোটি`
- **বাংলা digits everywhere** — pass `bangla: true` and every axis/value renders as ০–৯
- **Theme-aware** — colors fall back to your Material 3 `ColorScheme`; empty states ("No data yet" / "এখনো কোনো ডেটা নেই") built in

## Install

```yaml
dependencies:
  smart_charts_stats_kit:
    git:
      url: https://github.com/Keshab1997/smart_charts_stats_kit.git
      ref: main
```

## Quick Start

```dart
import 'package:smart_charts_stats_kit/smart_charts_stats_kit.dart';

// Monthly sales bars (Bangla digits + লাখ/কোটি units):
SmartBarChart(
  bangla: true,
  items: const [
    ChartBarDatum(label: 'জানু', value: 125000),
    ChartBarDatum(label: 'ফেব্রু', value: 98000),
    ChartBarDatum(label: 'মার্চ', value: 143000),
  ],
);

// Expense breakdown donut with center total:
SmartDonutChart(
  slices: const [
    ChartSliceDatum(label: 'Rent', value: 12000, color: Colors.indigo),
    ChartSliceDatum(label: 'Food', value: 8000, color: Colors.teal),
    ChartSliceDatum(label: 'Other', value: 4000, color: Colors.orange),
  ],
  strings: const ChartStrings.bn(),
);

// 7-day trend line:
SmartTrendSparkline(points: const [3, 5, 2, 8, 6, 9, 7]);

// Goal completion:
SmartProgressRing(progress: 0.72, subtitle: 'Monthly goal', bangla: true);

// Formatter on its own (labels, cards, tooltips):
ChartValueFormatter.compactCurrency(2500000, bangla: true); // ₹২৫.০লাখ
ChartValueFormatter.toBanglaDigits('2024');                 // ২০২৪
```

## API

| Symbol | What it does |
|---|---|
| `SmartBarChart(items:, height:, currencySymbol:, bangla:)` | vertical bars with value labels |
| `SmartDonutChart(slices:, size:, strokeWidth:, bangla:)` | donut + legend + center total |
| `SmartTrendSparkline(points:, height:)` | minimal trend line |
| `SmartProgressRing(progress:, size:, subtitle:, bangla:)` | 0–1 progress ring with % center |
| `ChartBarDatum` / `ChartSliceDatum` | chart data points |
| `ChartValueFormatter.compactCurrency` / `.toBanglaDigits` | ₹K/L/Cr + ০–৯ conversion |
| `ChartStrings` / `ChartStrings.bn()` | empty/total labels, English / বাংলা |
