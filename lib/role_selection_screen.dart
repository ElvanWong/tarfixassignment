import 'package:flutter/material.dart';
import 'student/student_login_screen.dart';
import 'admin/admin_login_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26.0, vertical: 16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 3.5,
                      decoration: const BoxDecoration(
                        color: Color(0xFFC8102E),
                        borderRadius: BorderRadius.horizontal(left: Radius.circular(2)),
                      ),
                    ),
                  ),
                  Expanded(child: Container(height: 3.5, color: const Color(0xFFF5B800))),
                  Expanded(
                    child: Container(
                      height: 3.5,
                      decoration: const BoxDecoration(
                        color: Color(0xFF14346B),
                        borderRadius: BorderRadius.horizontal(right: Radius.circular(2)),
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(flex: 2),
              Container(
                width: 96,
                height: 108,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF14346B).withOpacity(0.06),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(6),
                child: Image.network(
                  'https://upload.wikimedia.org/wikipedia/en/thumb/5/53/Tunku_Abdul_Rahman_University_of_Management_and_Technology_Logo.png/220px-Tunku_Abdul_Rahman_University_of_Management_and_Technology_Logo.png',
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => CustomPaint(
                    painter: _CampusCrestPainter(),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                  children: [
                    TextSpan(text: 'TAR-', style: TextStyle(color: Color(0xFF14346B))),
                    TextSpan(text: 'Fix', style: TextStyle(color: Color(0xFFC8102E))),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Campus Facility Maintenance Portal',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(flex: 2),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'SELECT YOUR PORTAL',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                    letterSpacing: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _buildPortalCard(
                context,
                icon: Icons.person_outline_rounded,
                title: 'Student / Staff Login',
                subtitle: 'Report and track campus issues',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StudentLoginScreen()),
                ),
              ),
              const SizedBox(height: 16),
              _buildPortalCard(
                context,
                icon: Icons.build_outlined,
                title: 'Admin / Maintenance\nLogin',
                subtitle: 'Manage facilities and requests',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminLoginScreen()),
                ),
              ),
              const Spacer(flex: 3),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF5B800),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Secure university access',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPortalCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required VoidCallback onTap,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: const Color(0xFF14346B), size: 25),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF14346B),
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFFC8102E),
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CampusCrestPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shieldPath = Path()
      ..moveTo(w * 0.1, h * 0.08)
      ..lineTo(w * 0.9, h * 0.08)
      ..lineTo(w * 0.9, h * 0.55)
      ..quadraticBezierTo(w * 0.9, h * 0.85, w * 0.5, h * 0.95)
      ..quadraticBezierTo(w * 0.1, h * 0.85, w * 0.1, h * 0.55)
      ..close();

    final bluePaint = Paint()..color = const Color(0xFF0088CE);
    canvas.drawPath(shieldPath, bluePaint);

    canvas.save();
    canvas.clipPath(shieldPath);
    final redPaint = Paint()..color = const Color(0xFFC8102E);
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h * 0.34), redPaint);
    canvas.restore();

    final borderPaint = Paint()
      ..color = const Color(0xFF14346B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    canvas.drawPath(shieldPath, borderPaint);

    final goldPaint = Paint()..color = const Color(0xFFF5B800);
    canvas.drawCircle(Offset(w * 0.38, h * 0.56), w * 0.13, goldPaint);
    canvas.drawCircle(Offset(w * 0.62, h * 0.56), w * 0.13, goldPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.47, h * 0.22, w * 0.06, h * 0.42), goldPaint);

    final flowerPaint = Paint()..color = const Color(0xFFC8102E);
    canvas.drawCircle(Offset(w * 0.5, h * 0.77), w * 0.09, flowerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}