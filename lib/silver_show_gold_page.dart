import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SilverShowGoldPage extends StatelessWidget {
  const SilverShowGoldPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'SILVER SHOW - GOLD',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 35,
                  height: 35,
                  child: CircularProgressIndicator(
                    value: 0.5,
                    strokeWidth: 3,
                    backgroundColor: const Color(0xFF2A2A2A),
                    valueColor: const AlwaysStoppedAnimation(
                      Color(0xFF00E676),
                    ),
                  ),
                ),
                Text(
                  '50%',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'JUN 28-30, 2025',
              style: GoogleFonts.outfit(
                color: const Color(0xFF8A8A8A),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'SUMMARY ACROSS STALLS',
              style: GoogleFonts.outfit(
                color: const Color(0xFF8A8A8A),
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSummaryCard('occupied', '31/40', Icons.home_outlined),
                _buildSummaryCard('vacant', '09/40', Icons.access_time),
                _buildSummaryCard('due', '5/40', Icons.refresh),
              ],
            ),
            const SizedBox(height: 32),
            _buildLegend(),
            const SizedBox(height: 16),
            Expanded(child: _buildStallGrid()),
            const SizedBox(height: 24),
            Text(
              'DUE NEEDS YOUR ATTENTION',
              style: GoogleFonts.outfit(
                color: const Color(0xFF8A8A8A),
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 16),
            _buildDueCard(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.outfit(
            color: const Color(0xFF8A8A8A),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildLegend() {
    return Row(
      children: [
        _buildLegendItem('31 occupied', const Color(0xFF00E676)),
        const SizedBox(width: 24),
        _buildLegendItem('09 vacant', const Color(0xFFFFEB34)),
        const SizedBox(width: 24),
        _buildLegendItem('05 due', const Color(0xFFEE4D37)),
      ],
    );
  }

  Widget _buildLegendItem(String text, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: GoogleFonts.outfit(
            color: const Color(0xFF8A8A8A),
            fontSize: 10,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildStallGrid() {
    final stallData = [
      {'number': '01', 'status': 'occupied'},
      {'number': '02', 'status': 'occupied'},
      {'number': '03', 'status': 'due'},
      {'number': '04', 'status': 'occupied'},
      {'number': '05', 'status': 'vacant'},
      {'number': '06', 'status': 'occupied'},
      {'number': '07', 'status': 'occupied'},
      {'number': '08', 'status': 'vacant'},
      {'number': '09', 'status': 'due'},
      {'number': '10', 'status': 'vacant'},
      {'number': '11', 'status': 'occupied'},
      {'number': '12', 'status': 'occupied'},
      {'number': '13', 'status': 'due'},
      {'number': '14', 'status': 'occupied'},
      {'number': '15', 'status': 'vacant'},
      {'number': '16', 'status': 'occupied'},
      {'number': '17', 'status': 'occupied'},
      {'number': '18', 'status': 'vacant'},
      {'number': '19', 'status': 'occupied'},
      {'number': '20', 'status': 'due'},
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.3,
      ),
      itemCount: stallData.length,
      itemBuilder: (context, index) {
        final stall = stallData[index];
        Color borderColor;

        switch (stall['status']) {
          case 'occupied':
            borderColor = const Color(0xFF00E676);
            break;
          case 'vacant':
            borderColor = const Color(0xFFFFEB34);
            break;
          case 'due':
            borderColor = const Color(0xFFEE4D37);
            break;
          default:
            borderColor = const Color(0xFF2A2A2A);
        }

        return Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: borderColor.withOpacity(0.6),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Center(
            child: Text(
              stall['number'] as String,
              style: GoogleFonts.outfit(
                color: borderColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                shadows: [
                  Shadow(
                    color: borderColor,
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDueCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFB42E4F),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(
              Icons.groups,
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'staff-20',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'SILVER SHOW - GOLD',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF8A8A8A),
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1.0,
                  ),
                ),
                Text(
                  '₹1,541',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFEE4D37),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: Color(0xFFEE4D37),
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'due since 2 days',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFEE4D37),
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 80,
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.home, 'home', true),
          _buildNavItem(Icons.credit_card, 'cards', false),
          _buildNavItem(Icons.payment, 'pay', false),
          _buildNavItem(Icons.card_giftcard, 'rewards', false),
          _buildNavItem(Icons.shopping_bag, 'shop', false),
          _buildNavItem(Icons.more_horiz, 'more', false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? Colors.white : const Color(0xFF8A8A8A),
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.outfit(
            color: isSelected ? Colors.white : const Color(0xFF8A8A8A),
            fontSize: 10,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
