import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() => runApp(const FinanceDashApp());

class FinanceDashApp extends StatelessWidget {
  const FinanceDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Financial Management',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: const FinancialDashboardPage(),
    );
  }
}

class FinancialDashboardPage extends StatelessWidget {
  const FinancialDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    // responsive grid: katta ekranda 12 column, kichikda 1-2 qator bo'lib ketadi
    final isWide = w >= 1100;
    final isMid = w >= 800 && w < 1100;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        title: const Text(
          'Financial Management',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.refresh)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.open_in_full)),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1300),
            child: Column(
              children: [
                // ===== Top Row =====
                _Grid(
                  columns: isWide ? 12 : (isMid ? 8 : 4),
                  gap: 12,
                  children: [
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _KpiMoneyCard(
                        title: 'Total Accounts Receivable',
                        amount: '\$6,621,280',
                        amountColor: const Color(0xFF2563EB),
                        trendColor: const Color(0xFF93C5FD),
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _KpiMoneyCard(
                        title: 'Total Accounts Payable',
                        amount: '\$1,630,270',
                        amountColor: const Color(0xFFEF4444),
                        trendColor: const Color(0xFFFCA5A5),
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _KpiPercentCard(
                        title: 'Equity Ratio',
                        value: '75.38 %',
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _KpiPercentCard(
                        title: 'Debt Equity',
                        value: '1.10 %',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ===== Gauges + Right bar chart =====
                _Grid(
                  columns: isWide ? 12 : (isMid ? 8 : 4),
                  gap: 12,
                  children: [
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _GaugeCard(
                        title: 'Current Ratio',
                        subtitle: '',
                        value: 0.62, // 0..1
                        centerText: '1.86 %',
                        color: const Color(0xFF2563EB),
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _GaugeCard(
                        title: 'DSI',
                        subtitle: '[Days Sales Inventory]',
                        value: 0.34,
                        centerText: '10 Days',
                        color: const Color(0xFFF59E0B),
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _GaugeCard(
                        title: 'DSO',
                        subtitle: '[Days Sales Outstanding]',
                        value: 0.24,
                        centerText: '7 Days',
                        color: const Color(0xFFEF4444),
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 3 : (isMid ? 4 : 4),
                      child: _GaugeCard(
                        title: 'DPO',
                        subtitle: '[Days Payable Outstanding]',
                        value: 0.78,
                        centerText: '28 Days',
                        color: const Color(0xFF10B981),
                      ),
                    ),

                    _GridItem(
                      // o'ngdagi chart: wide bo'lsa 12/12 emas, balki keyingi qatorda 12ga span beramiz
                      span: isWide ? 12 : (isMid ? 8 : 4),
                      child: _ChartCard(
                        title: 'Total Accounts Receivable and Payable Aging',
                        height: 260,
                        child: const _AgingBarChart(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ===== Bottom 2 charts =====
                _Grid(
                  columns: isWide ? 12 : (isMid ? 8 : 4),
                  gap: 12,
                  children: [
                    _GridItem(
                      span: isWide ? 6 : (isMid ? 8 : 4),
                      child: _ChartCard(
                        title: 'Net Working Capital vs Gross Working Capital',
                        height: 280,
                        child: const _WorkingCapitalLineChart(),
                      ),
                    ),
                    _GridItem(
                      span: isWide ? 6 : (isMid ? 8 : 4),
                      child: _ChartCard(
                        title: 'Profit and Loss summary',
                        height: 280,
                        child: const _ProfitLossStackedBarChart(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ===================== UI PIECES ===================== */

class _CardShell extends StatelessWidget {
  const _CardShell({
    required this.child,
    this.padding = const EdgeInsets.all(14),
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE7EAF0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D111827),
            blurRadius: 10,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _KpiMoneyCard extends StatelessWidget {
  const _KpiMoneyCard({
    required this.title,
    required this.amount,
    required this.amountColor,
    required this.trendColor,
  });

  final String title;
  final String amount;
  final Color amountColor;
  final Color trendColor;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  amount,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: amountColor,
                  ),
                ),
              ),
              // trend area (soddaroq)
              SizedBox(
                width: 70,
                height: 26,
                child: CustomPaint(
                  painter: _TinyTrendPainter(trendColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TinyTrendPainter extends CustomPainter {
  _TinyTrendPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color.withOpacity(0.35)
      ..style = PaintingStyle.fill;

    final stroke = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(0, size.height * 0.75)
      ..lineTo(size.width * 0.25, size.height * 0.55)
      ..lineTo(size.width * 0.45, size.height * 0.65)
      ..lineTo(size.width * 0.7, size.height * 0.4)
      ..lineTo(size.width, size.height * 0.3);

    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fill, p);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _KpiPercentCard extends StatelessWidget {
  const _KpiPercentCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
          ),
        ],
      ),
    );
  }
}

class _GaugeCard extends StatelessWidget {
  const _GaugeCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.centerText,
    required this.color,
  });

  final String title;
  final String subtitle;
  final double value; // 0..1
  final String centerText;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title, style: const TextStyle(fontSize: 12, color: Color(0xFF111827), fontWeight: FontWeight.w600)),
              ),
              const Icon(Icons.info_outline, size: 16, color: Color(0xFF9CA3AF)),
            ],
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
          ],
          const SizedBox(height: 10),
          SizedBox(
            height: 130,
            child: _SemiGauge(
              value: value.clamp(0, 1),
              color: color,
              centerText: centerText,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.title,
    required this.child,
    required this.height,
  });

  final String title;
  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Color(0xFF111827), fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          SizedBox(height: height, child: child),
        ],
      ),
    );
  }
}

/* ===================== Simple responsive grid ===================== */

class _Grid extends StatelessWidget {
  const _Grid({required this.columns, required this.gap, required this.children});

  final int columns;
  final double gap;
  final List<_GridItem> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, __) {
        final colW = (MediaQuery.of(context).size.width.clamp(320, 1300) - (gap * (columns - 1)) - 28) / columns;
        // 28 = padding left+right (14+14)

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: children.map((it) {
            final width = colW * it.span + gap * (it.span - 1);
            return SizedBox(width: width, child: it.child);
          }).toList(),
        );
      },
    );
  }
}

class _GridItem {
  _GridItem({required this.span, required this.child});
  final int span;
  final Widget child;
}

/* ===================== GAUGE ===================== */

class _SemiGauge extends StatelessWidget {
  const _SemiGauge({
    required this.value,
    required this.color,
    required this.centerText,
  });

  final double value;
  final Color color;
  final String centerText;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AspectRatio(
          aspectRatio: 1.35,
          child: PieChart(
            PieChartData(
              startDegreeOffset: 180,
              sectionsSpace: 0,
              centerSpaceRadius: 42,
              sections: [
                PieChartSectionData(
                  value: value * 100,
                  color: color,
                  radius: 22,
                  showTitle: false,
                ),
                PieChartSectionData(
                  value: (1 - value) * 100,
                  color: const Color(0xFFE5E7EB),
                  radius: 22,
                  showTitle: false,
                ),
              ],
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              centerText,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Color(0xFF111827)),
            ),
            const SizedBox(height: 6),
            // pastdagi scale (rasmga o‘xshatish uchun)
            const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('0', style: TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
                SizedBox(width: 80),
                Text('31', style: TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
              ],
            )
          ],
        ),
      ],
    );
  }
}

/* ===================== CHARTS ===================== */

class _AgingBarChart extends StatelessWidget {
  const _AgingBarChart();

  @override
  Widget build(BuildContext context) {
    final labels = ['Current', '1-30', '31-60', '61-90', '91+'];
    final ar = [2.49, 2.03, 1.00, 0.86, 0.47]; // million
    final ap = [1.34, 0.081, 0.086, 0.079, 0.046]; // million

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              getTitlesWidget: (v, meta) => Text(
                v == 0 ? '0' : '${v.toStringAsFixed(v < 1 ? 1 : 0)}M',
                style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, meta) {
                final i = v.toInt();
                if (i < 0 || i >= labels.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(labels[i], style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
                );
              },
            ),
          ),
        ),
        maxY: 3.0,
        barGroups: List.generate(labels.length, (i) {
          return BarChartGroupData(
            x: i,
            barsSpace: 6,
            barRods: [
              BarChartRodData(
                toY: ar[i],
                width: 14,
                borderRadius: BorderRadius.circular(4),
                color: const Color(0xFF2563EB),
              ),
              BarChartRodData(
                toY: ap[i],
                width: 14,
                borderRadius: BorderRadius.circular(4),
                color: const Color(0xFFEF4444),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _WorkingCapitalLineChart extends StatelessWidget {
  const _WorkingCapitalLineChart();

  @override
  Widget build(BuildContext context) {
    final months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final net = [-50, -20, 180, 260, 120, -10, 290, 520, -70, 310, 240, -30].map((e) => e.toDouble()).toList();
    final gross = [-30, 20, 240, 300, 200, 130, 310, 560, -10, 330, 260, -10].map((e) => e.toDouble()).toList();

    LineChartBarData makeLine(List<double> ys, Color c) {
      return LineChartBarData(
        spots: List.generate(ys.length, (i) => FlSpot(i.toDouble(), ys[i])),
        isCurved: false,
        color: c,
        barWidth: 2,
        dotData: const FlDotData(show: false),
      );
    }

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        minY: -200,
        maxY: 700,
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              getTitlesWidget: (v, meta) => Text(
                '${v.toInt()}K',
                style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (v, meta) {
                final i = v.toInt();
                if (i < 0 || i >= months.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(months[i], style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          makeLine(net, const Color(0xFFF59E0B)),   // Net Working Capital (orange)
          makeLine(gross, const Color(0xFF2563EB)), // Gross Working Capital (blue)
        ],
      ),
    );
  }
}

class _ProfitLossStackedBarChart extends StatelessWidget {
  const _ProfitLossStackedBarChart();

  @override
  Widget build(BuildContext context) {
    final months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];

    // 4 ta komponent: rasmga o'xshash stacked ko'rinish
    final a = [0.7, 0.9, 0.6, 0.8, 0.9, 1.0, 1.1, 1.0, 1.2, 1.3, 1.4, 1.6];
    final b = [0.4, 0.6, 0.5, 0.7, 0.8, 0.9, 0.9, 1.0, 1.1, 1.2, 1.4, 1.5];
    final c = [0.2, 0.2, 0.15, 0.2, 0.25, 0.25, 0.3, 0.35, 0.35, 0.4, 0.45, 0.5];
    final d = [-0.25, -0.3, -0.2, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]; // pastdagi qizil (minus)

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              getTitlesWidget: (v, meta) => Text(
                v == 0 ? '0' : '${v.toStringAsFixed(1)}M',
                style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, meta) {
                final i = v.toInt();
                if (i < 0 || i >= months.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(months[i], style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
                );
              },
            ),
          ),
        ),
        minY: -0.6,
        maxY: 3.5,
        barGroups: List.generate(months.length, (i) {
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: a[i] + b[i] + c[i],
                width: 16,
                borderRadius: BorderRadius.circular(4),
                rodStackItems: [
                  BarChartRodStackItem(0, a[i], const Color(0xFF2563EB)), // ko'k
                  BarChartRodStackItem(a[i], a[i] + b[i], const Color(0xFFF59E0B)), // sariq
                  BarChartRodStackItem(a[i] + b[i], a[i] + b[i] + c[i], const Color(0xFF10B981)), // yashil
                ],
              ),
              // minus qizil segment (alohida rod)
              BarChartRodData(
                toY: d[i],
                width: 16,
                borderRadius: BorderRadius.circular(4),
                color: const Color(0xFFEF4444),
              ),
            ],
            barsSpace: 6,
          );
        }),
      ),
    );
  }
}
