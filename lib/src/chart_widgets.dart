import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'chart_formatter.dart';
import 'chart_models.dart';

class SmartBarChart extends StatelessWidget {
  final List<ChartBarDatum> items;
  final double height;
  final String currencySymbol;
  final bool bangla;
  final ChartStrings strings;

  const SmartBarChart({
    super.key,
    required this.items,
    this.height = 190,
    this.currencySymbol = '₹',
    this.bangla = false,
    this.strings = const ChartStrings(),
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (items.isEmpty || items.every((e) => e.value <= 0)) {
      return SizedBox(
        height: height,
        child: Center(child: Text(strings.emptyLabel)),
      );
    }

    final maxVal = items.fold<double>(
      0,
      (prev, el) => el.value > prev ? el.value : prev,
    );

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        ChartValueFormatter.compactCurrency(
                          items[i].value,
                          symbol: currencySymbol,
                          bangla: bangla,
                        ),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          heightFactor:
                              (items[i].value / maxVal).clamp(0.05, 1.0),
                          widthFactor: 0.68,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: items[i].color ?? scheme.primary,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      items[i].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SmartDonutChart extends StatelessWidget {
  final List<ChartSliceDatum> slices;
  final double size;
  final double strokeWidth;
  final String currencySymbol;
  final bool bangla;
  final ChartStrings strings;

  const SmartDonutChart({
    super.key,
    required this.slices,
    this.size = 156,
    this.strokeWidth = 22,
    this.currencySymbol = '₹',
    this.bangla = false,
    this.strings = const ChartStrings(),
  });

  @override
  Widget build(BuildContext context) {
    final positive = slices.where((s) => s.value > 0).toList(growable: false);
    final total = positive.fold<double>(0, (sum, s) => sum + s.value);
    if (positive.isEmpty || total <= 0) {
      return SizedBox(
        height: size,
        child: Center(child: Text(strings.emptyLabel)),
      );
    }

    return Wrap(
      spacing: 20,
      runSpacing: 14,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.square(size),
                painter: _DonutPainter(
                  slices: positive,
                  total: total,
                  strokeWidth: strokeWidth,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    strings.totalLabel,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  Text(
                    ChartValueFormatter.compactCurrency(
                      total,
                      symbol: currencySymbol,
                      bangla: bangla,
                    ),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final s in positive)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: s.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${s.label} (${ChartValueFormatter.compactCurrency(s.value, symbol: currencySymbol, bangla: bangla)})',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<ChartSliceDatum> slices;
  final double total;
  final double strokeWidth;

  _DonutPainter({
    required this.slices,
    required this.total,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final insetRect = rect.deflate(strokeWidth / 2 + 2);
    var startAngle = -math.pi / 2;
    for (final slice in slices) {
      final sweep = (slice.value / total) * math.pi * 2;
      final paint = Paint()
        ..color = slice.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(insetRect, startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.slices != slices || oldDelegate.total != total;
}

class SmartTrendSparkline extends StatelessWidget {
  final List<double> points;
  final double height;
  final Color? lineColor;

  const SmartTrendSparkline({
    super.key,
    required this.points,
    this.height = 72,
    this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = lineColor ?? Theme.of(context).colorScheme.primary;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SparklinePainter(points: points, color: color),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> points;
  final Color color;

  _SparklinePainter({required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final minV = points.reduce(math.min);
    final maxV = points.reduce(math.max);
    final span = (maxV - minV) == 0 ? 1.0 : (maxV - minV);

    final path = Path();
    final fillPath = Path();
    for (var i = 0; i < points.length; i++) {
      final x = (i / (points.length - 1)) * size.width;
      final norm = (points[i] - minV) / span;
      final y = size.height - 6 - (norm * (size.height - 12));
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
      if (i == points.length - 1) {
        fillPath.lineTo(x, size.height);
        fillPath.close();
      }
    }

    final areaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withValues(alpha: 0.28),
          color.withValues(alpha: 0.01),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawPath(fillPath, areaPaint);

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.points != points || oldDelegate.color != color;
}

class SmartProgressRing extends StatelessWidget {
  final double progress;
  final double size;
  final String? subtitle;
  final bool bangla;

  const SmartProgressRing({
    super.key,
    required this.progress,
    this.size = 96,
    this.subtitle,
    this.bangla = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final clamped = progress.clamp(0.0, 1.0);
    final pctRaw = '${(clamped * 100).round()}%';
    final pctText =
        bangla ? ChartValueFormatter.toBanglaDigits(pctRaw) : pctRaw;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: clamped,
              strokeWidth: 9,
              backgroundColor: scheme.surfaceContainerHighest,
              color: scheme.primary,
              strokeCap: StrokeCap.round,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                pctText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
