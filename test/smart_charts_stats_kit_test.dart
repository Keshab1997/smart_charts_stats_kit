import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_charts_stats_kit/smart_charts_stats_kit.dart';

void main() {
  test('ChartValueFormatter formats Indian Lakh/Crore and Bangla digits', () {
    expect(
      ChartValueFormatter.compactCurrency(250000, symbol: '₹', bangla: false),
      '₹2.5L',
    );
    expect(
      ChartValueFormatter.compactCurrency(250000, symbol: '₹', bangla: true),
      '₹২.৫লাখ',
    );
  });

  testWidgets('Bar, Donut, Sparkline, and ProgressRing render in Bangla mode',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                SmartBarChart(
                  bangla: true,
                  strings: ChartStrings.bn(),
                  items: [
                    ChartBarDatum(label: 'জানু', value: 1200),
                    ChartBarDatum(label: 'ফেব্রু', value: 3500),
                  ],
                ),
                SmartDonutChart(
                  bangla: true,
                  strings: ChartStrings.bn(),
                  slices: [
                    ChartSliceDatum(
                      label: 'খাবার',
                      value: 2000,
                      color: Colors.teal,
                    ),
                    ChartSliceDatum(
                      label: 'ভাড়া',
                      value: 5000,
                      color: Colors.amber,
                    ),
                  ],
                ),
                SmartTrendSparkline(points: [10, 25, 18, 42, 55]),
                SmartProgressRing(
                  progress: 0.85,
                  bangla: true,
                  subtitle: 'সঠিক',
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('₹৭.০হা'), findsOneWidget);
    expect(find.text('৮৫%'), findsOneWidget);
  });
}
