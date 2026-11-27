class ChartValueFormatter {
  static String toBanglaDigits(String input) {
    const bn = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    final buf = StringBuffer();
    for (final unit in input.codeUnits) {
      if (unit >= 48 && unit <= 57) {
        buf.write(bn[unit - 48]);
      } else {
        buf.writeCharCode(unit);
      }
    }
    return buf.toString();
  }

  static String compactCurrency(
    double value, {
    String symbol = '₹',
    bool bangla = false,
  }) {
    final negative = value < 0;
    final absVal = value.abs();
    String body;
    if (absVal >= 10000000) {
      final n = (absVal / 10000000).toStringAsFixed(1);
      body = bangla ? '$nকোটি' : '${n}Cr';
    } else if (absVal >= 100000) {
      final n = (absVal / 100000).toStringAsFixed(1);
      body = bangla ? '$nলাখ' : '${n}L';
    } else if (absVal >= 1000) {
      final n = (absVal / 1000).toStringAsFixed(1);
      body = bangla ? '$nহা' : '${n}K';
    } else {
      body = absVal == absVal.roundToDouble()
          ? absVal.toInt().toString()
          : absVal.toStringAsFixed(1);
    }
    final formatted = '${negative ? '-' : ''}$symbol$body';
    return bangla ? toBanglaDigits(formatted) : formatted;
  }
}
