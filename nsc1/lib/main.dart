import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}
class UserProfile {
  String name;
  String email;
  String phone;
  String age;
  String weight;
  String height;
  String bloodType;
  String disease;
  String medication;
  String doctor;

  UserProfile({
    this.name = 'สมชาย ใจดี',
    this.email = 'somchai@email.com',
    this.phone = '081-234-5678',
    this.age = '58',
    this.weight = '68.5',
    this.height = '165',
    this.bloodType = 'A',
    this.disease = 'เบาหวาน',
    this.medication = 'Metformin',
    this.doctor = 'นพ.สมหมาย ใจดี',
  });
}

// Global instance
UserProfile userProfile = UserProfile();

// ===== DISEASE SELECTION SCREEN =====
class DiseaseSelectionScreen extends StatefulWidget {
  const DiseaseSelectionScreen({Key? key}) : super(key: key);

  @override
  State<DiseaseSelectionScreen> createState() => _DiseaseSelectionScreenState();
}

class _DiseaseSelectionScreenState extends State<DiseaseSelectionScreen> {
  String? _selectedDisease;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const SizedBox(height: 40),

    // Header
    Center(
    child: Column(
    children: [
    Container(
    width: 100,
    height: 100,
    decoration: BoxDecoration(
    gradient: LinearGradient(
    colors: [
    Theme.of(context).colorScheme.primary,
    Theme.of(context).colorScheme.tertiary,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
    BoxShadow(
    color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
    blurRadius: 20,
    offset: const Offset(0, 8),
    ),
    ],
    ),
    child: Icon(
    Icons.medical_services_rounded,
    size: 50,
    color: Theme.of(context).colorScheme.onPrimary,
    ),
    ),
    const SizedBox(height: 24),
    Text(
    'เลือกประเภทโรค',
    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
    fontWeight: FontWeight.w800,
    color: Theme.of(context).colorScheme.onSurface,
    ),
    ),
    const SizedBox(height: 8),
    Text(
    'กรุณาเลือกโรคที่คุณต้องการติดตาม\nเพื่อให้เราปรับแต่งแอปให้เหมาะสม',
    style: TextStyle(
    fontSize: 16,
    color: Theme.of(context).colorScheme.onSurfaceVariant,
    ),
    textAlign: TextAlign.center,
    ),
    ],
    ),
    ),

    const SizedBox(height: 48),

    // Disease Options
    Text(
    'เลือกโรคประจำตัว',
    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
    fontWeight: FontWeight.w700,
    ),
    ),
    const SizedBox(height: 16),

    // Diabetes Option
    _buildDiseaseCard(
    title: 'โรคเบาหวาน',
    subtitle: 'ติดตามระดับน้ำตาล คาร์โบไฮเดรต และอินซูลิน',
    icon: Icons.opacity_rounded,
    color: const Color(0xFFFF6B6B),
    value: 'diabetes',
    features: [
    '📊 ติดตามระดับน้ำตาลในเลือด',
    '🍽️ คำนวณคาร์โบไฮเดรตในอาหาร',
    '💉 คำนวณอินซูลิน',
    '📱 แจ้งเตือนตรวจน้ำตาล',
    '📈 กราฟแนวโน้มระดับน้ำตาล',
    ],
    ),

    const SizedBox(height: 16),

    // Kidney Disease Option
    _buildDiseaseCard(
    title: 'โรคไต',
    subtitle: 'ติดตามโซเดียม โปรตีน และการทำงานของไต',
    icon: Icons.water_drop_rounded,
    color: const Color(0xFF4ECDC4),
    value: 'kidney',
    features: [
    '🧂 ติดตามปริมาณโซเดียม',
    '🥩 คำนวณโปรตีนในอาหาร',
    '💧 ติดตามปริมาณน้ำที่ดื่ม',
    '🩺 บันทึกผลตรวจไต',
    '📋 แผนอาหารโซเดียมต่ำ',
    ],
    ),

    const SizedBox(height: 32),

    // Continue Button
    SizedBox(
    width: double.infinity,
    child: FilledButton(
    onPressed: _selectedDisease != null ? _continueToApp : null,
    style: FilledButton.styleFrom(
    padding: const EdgeInsets.symmetric(vertical: 18),
    ),
    child: const Text(
    'เข้าสู่แอป',
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
    ),
    ),

    const SizedBox(height: 16),

      // Skip Option (for demo)
      Center(
        child: TextButton(
          onPressed: () {
            setState(() {
              _selectedDisease = 'diabetes'; // Default to diabetes for demo
            });
            _continueToApp();
          },
          child: Text(
            'ข้ามขั้นตอนนี้ (Demo)',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),

      const SizedBox(height: 40),
    ],
    ),
        ),
        ),
    );
  }
Widget _buildDiseaseCard({
  required String title,
  required String subtitle,
  required IconData icon,
  required Color color,
  required String value,
  required List<String> features,
}) {
  final isSelected = _selectedDisease == value;

  return GestureDetector(
    onTap: () {
      setState(() {
        _selectedDisease = value;
      });
    },
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected
              ? color
              : Colors.grey.withOpacity(0.1),
          width: isSelected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? color.withOpacity(0.1)
                : Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? color : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'ฟีเจอร์หลัก:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text(
              feature,
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          )).toList(),
        ],
      ),
    ),
  );
}

  void _continueToApp() {
    if (_selectedDisease == null) return;

    if (_selectedDisease == 'diabetes') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MainScreen(),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('เลือกโปรแกรมสำหรับโรคเบาหวานแล้ว'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFFFF6B6B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } else if (_selectedDisease == 'kidney') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const KidneyMainScreen(),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('เลือกโปรแกรมสำหรับโรคไตแล้ว'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF4ECDC4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } else {
      // Show coming soon dialog for other diseases
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Icon(Icons.info_rounded, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 12),
              const Text('เร็วๆ นี้'),
            ],
          ),
          content: const Text(
            'ขณะนี้แอปรองรับเฉพาะโรคเบาหวานและโรคไตเท่านั้น\n'
                'โปรแกรมอื่นๆ จะเปิดให้บริการเร็วๆ นี้',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ปิด'),
            ),
          ],
        ),
      );
    }
  }
}
// ===== GLUCOSE CHART PAINTER =====
class GlucoseChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;

  GlucoseChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final pointPaint = Paint()..style = PaintingStyle.fill;
    final gridPaint = Paint()
      ..color = Colors.grey.withOpacity(0.3)
      ..strokeWidth = 1;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    final sortedData = List<Map<String, dynamic>>.from(data)
      ..sort((a, b) => (a['date'] as DateTime).compareTo(b['date'] as DateTime));

    if (sortedData.isEmpty) return;

    final values = sortedData.map((item) => item['value'] as int).toList();
    final minValue = values.reduce((a, b) => a < b ? a : b);
    final maxValue = values.reduce((a, b) => a > b ? a : b);

    final valueRange = maxValue - minValue;
    final adjustedMin = (minValue - valueRange * 0.1).clamp(0, double.infinity);
    final adjustedMax = maxValue + valueRange * 0.1;

    // วาดเส้นตาราง
    const gridLineCount = 5;
    for (int i = 0; i <= gridLineCount; i++) {
      final y = (size.height - 40) * i / gridLineCount + 20;
      canvas.drawLine(Offset(40, y), Offset(size.width - 20, y), gridPaint);

      final value = adjustedMax - (adjustedMax - adjustedMin) * i / gridLineCount;
      textPainter.text = TextSpan(
        text: '${value.round()}',
        style: const TextStyle(color: Colors.grey, fontSize: 12),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(5, y - 8));
    }

    // วาดจุดและเส้นเชื่อม
    final path = Path();
    for (int i = 0; i < sortedData.length; i++) {
      final x = 40 + (size.width - 60) * i / (sortedData.length - 1);
      final normalizedValue = ((sortedData[i]['value'] as int) - adjustedMin) / (adjustedMax - adjustedMin);
      final y = (size.height - 40) * (1 - normalizedValue) + 20;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      final glucose = sortedData[i]['value'] as int;
      Color pointColor;
      if (glucose < 70) {
        pointColor = Colors.red;
      } else if (glucose <= 180) {
        pointColor = Colors.green;
      } else if (glucose <= 250) {
        pointColor = Colors.orange;
      } else {
        pointColor = Colors.deepOrange;
      }

      pointPaint.color = pointColor;
      canvas.drawCircle(Offset(x, y), 4, pointPaint);

      textPainter.text = TextSpan(
        text: '${glucose}',
        style: TextStyle(
          color: pointColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x - textPainter.width / 2, y - 20));
    }

    paint.color = Colors.blue.withOpacity(0.7);
    canvas.drawPath(path, paint);

    // วาดเส้นอ้างอิง
    final normalValue = 100.0;
    if (normalValue >= adjustedMin && normalValue <= adjustedMax) {
      final normalY = (size.height - 40) * (1 - (normalValue - adjustedMin) / (adjustedMax - adjustedMin)) + 20;
      final normalPaint = Paint()
        ..color = Colors.green.withOpacity(0.5)
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke;

      canvas.drawLine(Offset(40, normalY), Offset(size.width - 20, normalY), normalPaint);

      textPainter.text = const TextSpan(
        text: 'ปกติ',
        style: TextStyle(color: Colors.green, fontSize: 10),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(size.width - 40, normalY - 8));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Balance Healthy',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.light,
        ),
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ===== LOGIN SCREEN =====
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                // Logo and Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.tertiary,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.favorite_rounded,
                          size: 50,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Balance Healthy',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'ดูแลสุขภาพได้ง่ายๆ ในทุกวัน',
                        style: TextStyle(
                          fontSize: 16,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 48),

                // Login Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.1),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'เข้าสู่ระบบ',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'กรุณากรอกข้อมูลเพื่อเข้าสู่ระบบ',
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Email Field
                      Text(
                        'อีเมล',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'example@email.com',
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(
                            Icons.email_rounded,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณากรอกอีเมล';
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            return 'รูปแบบอีเมลไม่ถูกต้อง';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      // Password Field
                      Text(
                        'รหัสผ่าน',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          hintText: 'รหัสผ่านของคุณ',
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(
                            Icons.lock_rounded,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณากรอกรหัสผ่าน';
                          }
                          if (value.length < 6) {
                            return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            _showForgotPasswordDialog();
                          },
                          child: Text(
                            'ลืมรหัสผ่าน?',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _isLoading ? null : _handleLogin,
                          child: _isLoading
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                              : const Text('เข้าสู่ระบบ'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Register Link
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ยังไม่มีบัญชี? ',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'สมัครสมาชิก',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Demo Login
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.info_rounded,
                        color: Theme.of(context).colorScheme.primary,
                        size: 20,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Demo: ใช้อีเมลใดก็ได้และรหัสผ่าน 123456',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate login delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // Navigate to disease selection screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DiseaseSelectionScreen(),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('เข้าสู่ระบบสำเร็จ! ยินดีต้อนรับ'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showForgotPasswordDialog() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ForgotPasswordScreen(),
      ),
    );
  }
}

// ===== REGISTER SCREEN =====
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'สมัครสมาชิก',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.tertiary,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ยินดีต้อนรับ! 🎉',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.onPrimary,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'สร้างบัญชีเพื่อเริ่มดูแลสุขภาพ',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.8),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.person_add_rounded,
                              color: Theme.of(context).colorScheme.onPrimary,
                              size: 32,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Form Fields
                _buildSection(
                  'ข้อมูลส่วนตัว',
                  Icons.person_rounded,
                  [
                    _buildTextField(
                      'ชื่อ-นามสกุล',
                      _nameController,
                      'เช่น สมชาย ใจดี',
                      Icons.badge_rounded,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      'อีเมล',
                      _emailController,
                      'example@email.com',
                      Icons.email_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    _buildPasswordField(
                      'รหัสผ่าน',
                      _passwordController,
                      'รหัสผ่านของคุณ',
                      _obscurePassword,
                          () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    const SizedBox(height: 16),
                    _buildPasswordField(
                      'ยืนยันรหัสผ่าน',
                      _confirmPasswordController,
                      'ยืนยันรหัสผ่านของคุณ',
                      _obscureConfirmPassword,
                          () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Terms and Conditions
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _acceptTerms,
                        onChanged: (value) {
                          setState(() => _acceptTerms = value ?? false);
                        },
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ยอมรับเงื่อนไขและข้อตกลง',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'กดเพื่ออ่านเงื่อนไขการใช้งานและนโยบายความเป็นส่วนตัว',
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.primary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Register Button
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading || !_acceptTerms ? null : _handleRegister,
                    child: _isLoading
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                        : const Text('สมัครสมาชิก'),
                  ),
                ),

                const SizedBox(height: 16),

                // Login Link
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'มีบัญชีแล้ว? ',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'เข้าสู่ระบบ',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField(
      String label,
      TextEditingController controller,
      String hint,
      IconData icon, {
        TextInputType? keyboardType,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Icon(
              icon,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(
      String label,
      TextEditingController controller,
      String hint,
      bool obscure,
      VoidCallback toggleObscure,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Icon(
              Icons.lock_rounded,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            suffixIcon: IconButton(
              onPressed: toggleObscure,
              icon: Icon(
                obscure ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('กรุณายอมรับเงื่อนไขและข้อตกลง'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.orange,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isLoading = false;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.green, size: 28),
            const SizedBox(width: 12),
            const Text('สมัครสมาชิกสำเร็จ!'),
          ],
        ),
        content: Text(
          'ยินดีต้อนรับ คุณ${_nameController.text}!\n'
              'บัญชีของคุณถูกสร้างเรียบร้อยแล้ว\n'
              'กรุณาเข้าสู่ระบบเพื่อเริ่มใช้งาน',
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('เข้าสู่ระบบ'),
          ),
        ],
      ),
    );
  }
}

// ===== MAIN SCREEN =====
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    FoodTrackingScreen(),
    MealPlanScreen(),
    HealthMonitorScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_rounded, 'หน้าหลัก'),
                _buildNavItem(1, Icons.restaurant_rounded, 'อาหาร'),
                _buildNavItem(2, Icons.calendar_today_rounded, 'แผน'),
                _buildNavItem(3, Icons.favorite_rounded, 'สุขภาพ'),
                _buildNavItem(4, Icons.person_rounded, 'โปรไฟล์'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? Theme.of(context).colorScheme.primaryContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                size: 22,
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected
                      ? Theme.of(context).colorScheme.onPrimaryContainer
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== HOME SCREEN =====
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Balance Healthy',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_rounded,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.tertiary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'สวัสดี คุณสมชาย! 👋',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'ดูแลสุขภาพได้ง่ายๆ ในทุกวัน',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.8),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.emoji_emotions_rounded,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Today's Summary
            Text(
              'สรุปวันนี้',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.6,
              children: const [
                _ModernStatsCard(
                  title: 'แคลอรี่',
                  value: '1,850',
                  target: '2,000 kcal',
                  icon: Icons.local_fire_department_rounded,
                  progress: 0.925,
                  color: Color(0xFFFF6B6B),
                ),
                _ModernStatsCard(
                  title: 'น้ำตาล',
                  value: '110',
                  target: '< 140 mg/dL',
                  icon: Icons.opacity_rounded,
                  progress: 0.7,
                  color: Color(0xFF4ECDC4),
                ),
                _ModernStatsCard(
                  title: 'โปรตีน',
                  value: '45',
                  target: '60 g',
                  icon: Icons.fitness_center_rounded,
                  progress: 0.75,
                  color: Color(0xFF45B7D1),
                ),
                _ModernStatsCard(
                  title: 'คาร์บ',
                  value: '185',
                  target: '250 g',
                  icon: Icons.bakery_dining_rounded,
                  progress: 0.74,
                  color: Color(0xFF96CEB4),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Quick Actions
            Text(
              'เมนูด่วน',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _ModernQuickAction(
                  title: 'สูตรอาหาร',
                  icon: Icons.menu_book_rounded,
                  color: const Color(0xFFEC4899),
                  onTap: () => _showRecipeDialog(context),
                ),
                _ModernQuickAction(
                  title: 'คิดเลขคาร์บ',
                  icon: Icons.calculate_rounded,
                  color: const Color(0xFF10B981),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CarbCalculatorScreen()),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  static void _showRecipeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.menu_book_rounded, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            const Text('สูตรอาหารแนะนำ'),
          ],
        ),
        content: const Text(
          'สูตรอาหารสำหรับผู้ป่วยเบาหวาน\n\n'
              '🍲 ต้มจืดเต้าหู้หมูสับ\n'
              '🥬 ผัดผักบุ้งไฟแดง (โซเดียมต่ำ)\n'
              '🐟 ปลาซาบะย่างมะนาว\n'
              '🍚 ข้าวกล้องหอมมะลิ',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }
}

class _ModernStatsCard extends StatelessWidget {
  final String title;
  final String value;
  final String target;
  final IconData icon;
  final double progress;
  final Color color;

  const _ModernStatsCard({
    required this.title,
    required this.value,
    required this.target,
    required this.icon,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: color, size: 14),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Text(
            '/ $target',
            style: TextStyle(
              fontSize: 9,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            borderRadius: BorderRadius.circular(2),
            minHeight: 3,
          ),
        ],
      ),
    );
  }
}

class _ModernQuickAction extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ModernQuickAction({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.grey.withOpacity(0.1),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== FOOD TRACKING SCREEN =====
class FoodTrackingScreen extends StatefulWidget {
  const FoodTrackingScreen({Key? key}) : super(key: key);

  @override
  State<FoodTrackingScreen> createState() => _FoodTrackingScreenState();
}

class _FoodTrackingScreenState extends State<FoodTrackingScreen> {
  final TextEditingController _foodController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedMeal = 'เช้า';

  List<Map<String, Object>> todayMeals = [
    <String, Object>{
      'meal': 'เช้า',
      'foods': <Map<String, Object>>[
        <String, Object>{'name': 'ข้าวต้มใส่ไข่', 'calories': 250, 'sodium': 300, 'protein': 12, 'carbs': 45},
        <String, Object>{'name': 'น้ำผลไม้สดใส', 'calories': 80, 'sodium': 5, 'protein': 1, 'carbs': 20},
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'บันทึกอาหาร',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add Food Form
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.add_circle_rounded,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'เพิ่มอาหารใหม่',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Meal Selection
                  Text(
                    'มื้ออาหาร',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedMeal,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: ['เช้า', 'กลางวัน', 'เย็น', 'ว่าง'].map((meal) {
                        return DropdownMenuItem(
                          value: meal,
                          child: Text('มื้อ$meal'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedMeal = value);
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Food Name Input
                  Text(
                    'ชื่ออาหาร',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _foodController,
                    decoration: InputDecoration(
                      hintText: 'เช่น ข้าวสวย, ไก่ต้ม, ปลาซาบะ',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.restaurant_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Amount Input
                  Text(
                    'ปริมาณ (กรัม)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '100',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.scale_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _addFood,
                      child: const Text('เพิ่มอาหาร'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Today's Meals
            Text(
              'อาหารวันนี้',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            if (todayMeals.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.restaurant_menu_rounded,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ยังไม่มีการบันทึกอาหาร',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...todayMeals.map((meal) => _buildMealSection(meal)).toList(),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildMealSection(Map<String, Object> meal) {
    final List<Map<String, Object>> foods = meal['foods'] as List<Map<String, Object>>;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'มื้อ${meal['meal']}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${foods.length} รายการ',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...foods.map((food) => _buildFoodItem(food, meal['meal'] as String)).toList(),
        ],
      ),
    );
  }

  Widget _buildFoodItem(Map<String, Object> food, String mealType) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food['name'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${food['calories']} kcal • ${food['carbs']} g คาร์บ',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _deleteFoodItem(food['name'] as String, mealType),
            icon: Icon(
              Icons.delete_rounded,
              color: Theme.of(context).colorScheme.error,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  void _addFood() {
    final String foodName = _foodController.text.trim();
    final String amountText = _amountController.text.trim();

    if (foodName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกชื่ออาหาร'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (amountText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกปริมาณอาหาร'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final double? amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกปริมาณที่ถูกต้อง'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final Map<String, Object> newFood = {
      'name': foodName,
      'calories': (amount * 1.5).round(),
      'carbs': (amount * 0.2).round(),
    };

    setState(() {
      int mealIndex = -1;
      for (int i = 0; i < todayMeals.length; i++) {
        if (todayMeals[i]['meal'] == _selectedMeal) {
          mealIndex = i;
          break;
        }
      }

      if (mealIndex != -1) {
        (todayMeals[mealIndex]['foods'] as List<Map<String, Object>>).add(newFood);
      } else {
        todayMeals.add({
          'meal': _selectedMeal,
          'foods': [newFood],
        });
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('เพิ่ม "$foodName" ในมื้อ$_selectedMeal เรียบร้อยแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    _foodController.clear();
    _amountController.clear();
  }

  void _deleteFoodItem(String foodName, String mealType) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('ยืนยันการลบ'),
        content: Text('ต้องการลบ "$foodName" ออกจากมื้อ$mealType ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                int mealIndex = todayMeals.indexWhere((meal) => meal['meal'] == mealType);
                if (mealIndex != -1) {
                  final List<Map<String, Object>> foods =
                  todayMeals[mealIndex]['foods'] as List<Map<String, Object>>;
                  foods.removeWhere((food) => food['name'] == foodName);
                  if (foods.isEmpty) {
                    todayMeals.removeAt(mealIndex);
                  }
                }
              });

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบ "$foodName" เรียบร้อยแล้ว'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
// ===== MEAL PLAN SCREEN =====
class MealPlanScreen extends StatefulWidget {
  const MealPlanScreen({Key? key}) : super(key: key);

  @override
  State<MealPlanScreen> createState() => _MealPlanScreenState();
}

class _MealPlanScreenState extends State<MealPlanScreen> {
  Map<String, List<Map<String, String>>> weeklyPlan = {
    'จันทร์': [
      {'meal': 'เช้า', 'food': 'โจ๊กหมูสับ + กล้วยหอม', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ปลาซาบะย่าง', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'ต้มจืดเต้าหู้หมูสับ + สลัด', 'emoji': '🌙'},
    ],
    'อังคาร': [
      {'meal': 'เช้า', 'food': 'ข้าวต้มไก่ + ผลไม้', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + แกงจืดมะระยัดไส้', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'สลัดไก่ + ข้าวกล้อง', 'emoji': '🌙'},
    ],
    'พุธ': [
      {'meal': 'เช้า', 'food': 'ขนมปังโฮลวีต + ไข่ต้ม', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ปลาทูน่าสด', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'ต้มยำปลา + ข้าวกล้อง', 'emoji': '🌙'},
    ],
    'พฤหัสบดี': [
      {'meal': 'เช้า', 'food': 'โอ๊ตมีล + นม', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ไก่ย่าง', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'แกงเขียวหวานไก่ + ข้าวกล้อง', 'emoji': '🌙'},
    ],
    'ศุกร์': [
      {'meal': 'เช้า', 'food': 'ข้าวต้มปลา + ผักต้ม', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + หมูย่าง', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'ผัดผักรวม + เต้าหู้', 'emoji': '🌙'},
    ],
    'เสาร์': [
      {'meal': 'เช้า', 'food': 'ขนมปัง + อโวคาโด', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + แกงส้มปลา', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'สปาเก็ตตี้โฮลวีต + สลัด', 'emoji': '🌙'},
    ],
    'อาทิตย์': [
      {'meal': 'เช้า', 'food': 'ข้าวโอ๊ต + ผลไม้', 'emoji': '🌅'},
      {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ปลานึ่งมะนาว', 'emoji': '☀️'},
      {'meal': 'เย็น', 'food': 'แกงจืดฟักทอง + ข้าวกล้อง', 'emoji': '🌙'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'แผนการกิน',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: _showAddDayDialog,
            icon: Icon(
              Icons.add_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plan Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.tertiary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'แผนสัปดาห์นี้',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'แก้ไขได้',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'แผนอาหารที่เหมาะสำหรับผู้ป่วยเบาหวาน - สามารถปรับแต่งได้',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onTertiary.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Weekly Plan
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'แผนรายวัน',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton.icon(
                  onPressed: _resetToDefault,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('รีเซ็ต'),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            ...weeklyPlan.entries.map((entry) => _buildDayPlan(context, entry.key, entry.value)).toList(),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildDayPlan(BuildContext context, String day, List<Map<String, String>> meals) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'วัน$day',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '1,850 kcal',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 8),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'add') {
                    _showAddMealDialog(day);
                  } else if (value == 'delete') {
                    _showDeleteDayDialog(day);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'add',
                    child: Row(
                      children: [
                        Icon(Icons.add_rounded, size: 16),
                        SizedBox(width: 8),
                        Text('เพิ่มมื้อ'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_rounded, size: 16, color: Colors.red),
                        SizedBox(width: 8),
                        Text('ลบวัน', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
                child: Icon(
                  Icons.more_vert_rounded,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...meals.asMap().entries.map((entry) {
            int index = entry.key;
            Map<String, String> meal = entry.value;
            return _buildMealRow(context, day, index, meal);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildMealRow(BuildContext context, String day, int mealIndex, Map<String, String> meal) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(meal['emoji'] ?? '🍽️', style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal['meal'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                Text(
                  meal['food'] ?? '',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _showEditMealDialog(day, mealIndex, meal),
                icon: Icon(
                  Icons.edit_rounded,
                  size: 16,
                  color: Theme.of(context).colorScheme.primary,
                ),
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: const EdgeInsets.all(4),
              ),
              IconButton(
                onPressed: () => _deleteMeal(day, mealIndex),
                icon: const Icon(
                  Icons.delete_rounded,
                  size: 16,
                  color: Colors.red,
                ),
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: const EdgeInsets.all(4),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showEditMealDialog(String day, int mealIndex, Map<String, String> meal) {
    final TextEditingController foodController = TextEditingController(text: meal['food']);
    String selectedMeal = meal['meal'] ?? 'เช้า';
    String selectedEmoji = meal['emoji'] ?? '🌅';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('แก้ไขมื้อ${meal['meal']} วัน$day'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ประเภทมื้อ', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  value: selectedMeal,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: [
                    {'meal': 'เช้า', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'emoji': '🌙'},
                    {'meal': 'ว่าง', 'emoji': '🍎'},
                  ].map((item) {
                    return DropdownMenuItem(
                      value: item['meal'],
                      child: Row(
                        children: [
                          Text(item['emoji']!, style: const TextStyle(fontSize: 18)),
                          const SizedBox(width: 8),
                          Text('มื้อ${item['meal']}'),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() {
                        selectedMeal = value;
                        selectedEmoji = {
                          'เช้า': '🌅',
                          'กลางวัน': '☀️',
                          'เย็น': '🌙',
                          'ว่าง': '🍎',
                        }[value] ?? '🍽️';
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text('เมนูอาหาร', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              TextField(
                controller: foodController,
                decoration: InputDecoration(
                  hintText: 'เช่น ข้าวกล้อง + ไก่ย่าง',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ยกเลิก'),
            ),
            FilledButton(
              onPressed: () {
                if (foodController.text.trim().isNotEmpty) {
                  setState(() {
                    weeklyPlan[day]![mealIndex] = {
                      'meal': selectedMeal,
                      'food': foodController.text.trim(),
                      'emoji': selectedEmoji,
                    };
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('แก้ไขมื้อ$selectedMeal วัน$day เรียบร้อยแล้ว'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                }
              },
              child: const Text('บันทึก'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddMealDialog(String day) {
    final TextEditingController foodController = TextEditingController();
    String selectedMeal = 'เช้า';
    String selectedEmoji = '🌅';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('เพิ่มมื้อใหม่ วัน$day'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ประเภทมื้อ', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  value: selectedMeal,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: [
                    {'meal': 'เช้า', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'emoji': '🌙'},
                    {'meal': 'ว่าง', 'emoji': '🍎'},
                  ].map((item) {
                    return DropdownMenuItem(
                      value: item['meal'],
                      child: Row(
                        children: [
                          Text(item['emoji']!, style: const TextStyle(fontSize: 18)),
                          const SizedBox(width: 8),
                          Text('มื้อ${item['meal']}'),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() {
                        selectedMeal = value;
                        selectedEmoji = {
                          'เช้า': '🌅',
                          'กลางวัน': '☀️',
                          'เย็น': '🌙',
                          'ว่าง': '🍎',
                        }[value] ?? '🍽️';
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text('เมนูอาหาร', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              TextField(
                controller: foodController,
                decoration: InputDecoration(
                  hintText: 'เช่น ข้าวกล้อง + ไก่ย่าง',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ยกเลิก'),
            ),
            FilledButton(
              onPressed: () {
                if (foodController.text.trim().isNotEmpty) {
                  setState(() {
                    weeklyPlan[day]!.add({
                      'meal': selectedMeal,
                      'food': foodController.text.trim(),
                      'emoji': selectedEmoji,
                    });
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('เพิ่มมื้อ$selectedMeal วัน$day เรียบร้อยแล้ว'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                }
              },
              child: const Text('เพิ่ม'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddDayDialog() {
    final TextEditingController dayController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('เพิ่มวันใหม่'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ชื่อวัน', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            TextField(
              controller: dayController,
              decoration: InputDecoration(
                hintText: 'เช่น จันทร์, อังคาร, วันพิเศษ',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          FilledButton(
            onPressed: () {
              if (dayController.text.trim().isNotEmpty) {
                setState(() {
                  weeklyPlan[dayController.text.trim()] = [
                    {'meal': 'เช้า', 'food': 'เพิ่มเมนูอาหาร', 'emoji': '🌅'},
                  ];
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('เพิ่มวัน${dayController.text.trim()} เรียบร้อยแล้ว'),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              }
            },
            child: const Text('เพิ่ม'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDayDialog(String day) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('ยืนยันการลบ'),
        content: Text('ต้องการลบแผนอาหารวัน$day ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                weeklyPlan.remove(day);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบวัน$day เรียบร้อยแล้ว'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _deleteMeal(String day, int mealIndex) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('ยืนยันการลบ'),
        content: Text('ต้องการลบมื้อ${weeklyPlan[day]![mealIndex]['meal']} วัน$day ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                weeklyPlan[day]!.removeAt(mealIndex);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบมื้ออาหารเรียบร้อยแล้ว'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _resetToDefault() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('รีเซ็ตแผนอาหาร'),
        content: const Text('ต้องการรีเซ็ตแผนอาหารกลับเป็นค่าเริ่มต้นหรือไม่?\nการเปลี่ยนแปลงทั้งหมดจะหายไป'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                weeklyPlan = {
                  'จันทร์': [
                    {'meal': 'เช้า', 'food': 'โจ๊กหมูสับ + กล้วยหอม', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ปลาซาบะย่าง', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'ต้มจืดเต้าหู้หมูสับ + สลัด', 'emoji': '🌙'},
                  ],
                  'อังคาร': [
                    {'meal': 'เช้า', 'food': 'ข้าวต้มไก่ + ผลไม้', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + แกงจืดมะระยัดไส้', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'สลัดไก่ + ข้าวกล้อง', 'emoji': '🌙'},
                  ],
                  'พุธ': [
                    {'meal': 'เช้า', 'food': 'ขนมปังโฮลวีต + ไข่ต้ม', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ปลาทูน่าสด', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'ต้มยำปลา + ข้าวกล้อง', 'emoji': '🌙'},
                  ],
                  'พฤหัสบดี': [
                    {'meal': 'เช้า', 'food': 'โอ๊ตมีล + นม', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ไก่ย่าง', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'แกงเขียวหวานไก่ + ข้าวกล้อง', 'emoji': '🌙'},
                  ],
                  'ศุกร์': [
                    {'meal': 'เช้า', 'food': 'ข้าวต้มปลา + ผักต้ม', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + หมูย่าง', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'ผัดผักรวม + เต้าหู้', 'emoji': '🌙'},
                  ],
                  'เสาร์': [
                    {'meal': 'เช้า', 'food': 'ขนมปัง + อโวคาโด', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + แกงส้มปลา', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'สปาเก็ตตี้โฮลวีต + สลัด', 'emoji': '🌙'},
                  ],
                  'อาทิตย์': [
                    {'meal': 'เช้า', 'food': 'ข้าวโอ๊ต + ผลไม้', 'emoji': '🌅'},
                    {'meal': 'กลางวัน', 'food': 'ข้าวกล้อง + ปลานึ่งมะนาว', 'emoji': '☀️'},
                    {'meal': 'เย็น', 'food': 'แกงจืดฟักทอง + ข้าวกล้อง', 'emoji': '🌙'},
                  ],
                };
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('รีเซ็ตแผนอาหารเรียบร้อยแล้ว'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            child: const Text('รีเซ็ต', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
// ===== HEALTH MONITOR SCREEN =====
class HealthMonitorScreen extends StatefulWidget {
  const HealthMonitorScreen({Key? key}) : super(key: key);

  @override
  State<HealthMonitorScreen> createState() => _HealthMonitorScreenState();
}

class _HealthMonitorScreenState extends State<HealthMonitorScreen> {
  final TextEditingController _glucoseController = TextEditingController();
  String _selectedTimeType = 'ก่อนอาหาร';
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedTime = TimeOfDay.now();
  }

  List<Map<String, dynamic>> glucoseHistory = [
    {
      'value': 110,
      'date': DateTime.now().subtract(const Duration(hours: 2)),
      'time': 'หลังอาหาร',
      'measureTime': '14:30'
    },
    {
      'value': 95,
      'date': DateTime.now().subtract(const Duration(hours: 8)),
      'time': 'ก่อนอาหาร',
      'measureTime': '08:00'
    },
    {
      'value': 120,
      'date': DateTime.now().subtract(const Duration(hours: 12)),
      'time': 'หลังอาหาร',
      'measureTime': '20:30'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'ติดตามสุขภาพ',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Glucose Trend Chart
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.trending_up_rounded,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'แนวโน้มระดับน้ำตาล',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (glucoseHistory.isNotEmpty)
                    SizedBox(
                      height: 200,
                      child: CustomPaint(
                        painter: GlucoseChartPainter(glucoseHistory),
                        size: Size.infinite,
                      ),
                    )
                  else
                    Container(
                      height: 200,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.show_chart_rounded,
                              size: 48,
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'ยังไม่มีข้อมูลสำหรับแสดงกราฟ',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Add Record Form
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.add_circle_rounded,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'เพิ่มค่าน้ำตาลใหม่',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'ระดับน้ำตาลในเลือด',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _glucoseController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'เช่น 110',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.opacity_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      suffixText: 'mg/dL',
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Time Type Selection
                  Text(
                    'ประเภทการวัด',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedTimeType,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: ['ก่อนอาหาร', 'หลังอาหาร', 'ก่อนนอน', 'ตื่นนอน'].map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedTimeType = value);
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Time Selection
                  Text(
                    'เวลาที่วัด',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _selectTime,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _addGlucoseRecord,
                      child: const Text('บันทึกข้อมูล'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Glucose History
            Text(
              'ประวัติค่าน้ำตาล',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            if (glucoseHistory.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.history_rounded,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ยังไม่มีประวัติการบันทึก',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...glucoseHistory.map((record) => _buildGlucoseHistoryItem(record)).toList(),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getGlucoseStatus(int glucose) {
    if (glucose < 70) {
      return {
        'color': Colors.red,
        'message': 'ระดับน้ำตาลต่ำ',
        'icon': Icons.arrow_downward_rounded,
      };
    } else if (glucose >= 71 && glucose <= 180) {
      return {
        'color': Colors.green,
        'message': 'ระดับน้ำตาลปกติ',
        'icon': Icons.check_circle_rounded,
      };
    } else if (glucose >= 181 && glucose <= 250) {
      return {
        'color': Colors.orange,
        'message': 'เริ่มสูง ให้ระมัดระวัง',
        'icon': Icons.warning_rounded,
      };
    } else {
      return {
        'color': Colors.deepOrange,
        'message': 'สูงมาก ให้รีบแก้ไข',
        'icon': Icons.priority_high_rounded,
      };
    }
  }

  Widget _buildGlucoseHistoryItem(Map<String, dynamic> record) {
    final int glucose = record['value'];
    final DateTime date = record['date'];
    final String timeType = record['time'];
    final String measureTime = record['measureTime'] ?? '';
    final status = _getGlucoseStatus(glucose);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (status['color'] as Color).withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 50,
            decoration: BoxDecoration(
              color: status['color'] as Color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '$glucose mg/dL',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: status['color'] as Color,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      status['icon'] as IconData,
                      color: status['color'] as Color,
                      size: 16,
                    ),
                  ],
                ),
                Text(
                  status['message'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        timeType,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    if (measureTime.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      Icon(
                        Icons.access_time_rounded,
                        size: 12,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        measureTime,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatDateTime(date),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                _formatDate(date),
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} วันที่แล้ว';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ชั่วโมงที่แล้ว';
    } else {
      return '${difference.inMinutes} นาทีที่แล้ว';
    }
  }

  String _formatDate(DateTime dateTime) {
    final months = [
      'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
      'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'
    ];
    return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year + 543}';
  }

  void _addGlucoseRecord() {
    final String glucoseText = _glucoseController.text.trim();

    if (glucoseText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกค่าระดับน้ำตาล'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final int? glucose = int.tryParse(glucoseText);
    if (glucose == null || glucose <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกค่าที่ถูกต้อง'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final newRecord = {
      'value': glucose,
      'date': DateTime.now(),
      'time': _selectedTimeType,
      'measureTime': '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
    };

    setState(() {
      glucoseHistory.insert(0, newRecord);
      if (glucoseHistory.length > 20) {
        glucoseHistory.removeLast();
      }
    });

    final status = _getGlucoseStatus(glucose);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('บันทึกค่าน้ำตาล $glucose mg/dL ($_selectedTimeType) เรียบร้อยแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: status['color'] as Color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    _glucoseController.clear();
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }
}

// ===== PROFILE SCREEN =====
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'โปรไฟล์',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Header
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.tertiary,
                  ],
                ),
              ),
              child: Icon(
                Icons.person_rounded,
                size: 60,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              userProfile.name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'ผู้ป่วย${userProfile.disease}',
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 32),

            // Profile Sections
            _buildProfileSection(
              context,
              'ข้อมูลส่วนตัว',
              Icons.person_rounded,
              [
                _buildProfileItem(Icons.cake_rounded, 'อายุ', '${userProfile.age} ปี'),
                _buildProfileItem(Icons.monitor_weight_rounded, 'น้ำหนัก', '${userProfile.weight} kg'),
                _buildProfileItem(Icons.height_rounded, 'ส่วนสูง', '${userProfile.height} cm'),
                _buildProfileItem(Icons.bloodtype_rounded, 'หมู่เลือด', userProfile.bloodType),
              ],
            ),

            const SizedBox(height: 20),

            _buildProfileSection(
              context,
              'ข้อมูลทางการแพทย์',
              Icons.medical_services_rounded,
              [
                _buildProfileItem(Icons.health_and_safety_rounded, 'โรคประจำตัว', userProfile.disease),
                _buildProfileItem(Icons.medication_rounded, 'ยาที่รับประทาน', userProfile.medication),
                _buildProfileItem(Icons.local_hospital_rounded, 'แพทย์ประจำ', userProfile.doctor),
              ],
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EditProfileScreen(),
                    ),
                  );

                  // รีเฟรชหน้าเมื่อกลับมา
                  if (result == true) {
                    setState(() {});
                  }
                },
                child: const Text('แก้ไขโปรไฟล์'),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context, String title, IconData icon, List<Widget> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...items,
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ===== EDIT PROFILE SCREEN =====
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _ageController;
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;
  late final TextEditingController _medicationController;
  late final TextEditingController _doctorController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  late String _selectedDisease;
  late String _selectedBloodType;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current user data
    _nameController = TextEditingController(text: userProfile.name);
    _emailController = TextEditingController(text: userProfile.email);
    _phoneController = TextEditingController(text: userProfile.phone);
    _ageController = TextEditingController(text: userProfile.age);
    _weightController = TextEditingController(text: userProfile.weight);
    _heightController = TextEditingController(text: userProfile.height);
    _medicationController = TextEditingController(text: userProfile.medication);
    _doctorController = TextEditingController(text: userProfile.doctor);

    _selectedDisease = userProfile.disease;
    _selectedBloodType = userProfile.bloodType;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _medicationController.dispose();
    _doctorController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'แก้ไขโปรไฟล์',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Profile Picture Section
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.1),
                  ),
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Theme.of(context).colorScheme.primary,
                                Theme.of(context).colorScheme.tertiary,
                              ],
                            ),
                          ),
                          child: Icon(
                            Icons.person_rounded,
                            size: 50,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(context).colorScheme.surface,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.camera_alt_rounded,
                              color: Theme.of(context).colorScheme.onPrimary,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'แตะเพื่อเปลี่ยนรูปโปรไฟล์',
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Personal Information Section
              _buildSection(
                'ข้อมูลส่วนตัว',
                Icons.person_rounded,
                [
                  _buildTextField(
                    'ชื่อ-นามสกุล',
                    _nameController,
                    Icons.badge_rounded,
                    required: true,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    'อีเมล',
                    _emailController,
                    Icons.email_rounded,
                    keyboardType: TextInputType.emailAddress,
                    required: true,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    'เบอร์โทรศัพท์',
                    _phoneController,
                    Icons.phone_rounded,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'อายุ',
                          _ageController,
                          Icons.cake_rounded,
                          keyboardType: TextInputType.number,
                          suffixText: 'ปี',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDropdownField(
                          'หมู่เลือด',
                          _selectedBloodType,
                          ['A', 'B', 'AB', 'O'],
                          Icons.bloodtype_rounded,
                              (value) => setState(() => _selectedBloodType = value!),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Physical Information Section
              _buildSection(
                'ข้อมูลร่างกาย',
                Icons.monitor_weight_rounded,
                [
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'น้ำหนัก',
                          _weightController,
                          Icons.monitor_weight_rounded,
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                          suffixText: 'kg',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildTextField(
                          'ส่วนสูง',
                          _heightController,
                          Icons.height_rounded,
                          keyboardType: TextInputType.number,
                          suffixText: 'cm',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_weightController.text.isNotEmpty && _heightController.text.isNotEmpty)
                    _buildBMIDisplay(),
                ],
              ),

              const SizedBox(height: 20),

              // Medical Information Section
              _buildSection(
                'ข้อมูลทางการแพทย์',
                Icons.medical_services_rounded,
                [
                  _buildDropdownField(
                    'โรคประจำตัว',
                    _selectedDisease,
                    ['เบาหวาน', 'โรคไต', 'ความดันโลหิตสูง', 'โรคหัวใจ', 'อื่นๆ'],
                    Icons.health_and_safety_rounded,
                        (value) => setState(() => _selectedDisease = value!),
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    'ยาที่รับประทาน',
                    _medicationController,
                    Icons.medication_rounded,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    'แพทย์ประจำ',
                    _doctorController,
                    Icons.local_hospital_rounded,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isLoading ? null : _saveProfile,
                  child: _isLoading
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                      : const Text(
                    'บันทึกข้อมูล',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField(
      String label,
      TextEditingController controller,
      IconData icon, {
        TextInputType? keyboardType,
        String? suffixText,
        bool required = false,
        int maxLines = 1,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          required ? '$label *' : label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: required ? Theme.of(context).colorScheme.primary : null,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Icon(
              icon,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            suffixText: suffixText,
          ),
          validator: required
              ? (value) {
            if (value == null || value.trim().isEmpty) {
              return 'กรุณากรอก$label';
            }
            return null;
          }
              : null,
        ),
      ],
    );
  }

  Widget _buildDropdownField(
      String label,
      String value,
      List<String> items,
      IconData icon,
      ValueChanged<String?> onChanged,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButton<String>(
                  value: value,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: items.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: onChanged,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBMIDisplay() {
    final double weight = double.tryParse(_weightController.text) ?? 0;
    final double height = double.tryParse(_heightController.text) ?? 0;

    if (weight > 0 && height > 0) {
      final double bmi = weight / ((height / 100) * (height / 100));
      String bmiStatus;
      Color bmiColor;

      if (bmi < 18.5) {
        bmiStatus = 'น้ำหนักน้อย';
        bmiColor = Colors.blue;
      } else if (bmi < 25) {
        bmiStatus = 'น้ำหนักปกติ';
        bmiColor = Colors.green;
      } else if (bmi < 30) {
        bmiStatus = 'น้ำหนักเกิน';
        bmiColor = Colors.orange;
      } else {
        bmiStatus = 'อ้วน';
        bmiColor = Colors.red;
      }

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bmiColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: bmiColor.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.monitor_weight_rounded,
              color: bmiColor,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ดัชนีมวลกาย (BMI)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: bmiColor,
                    ),
                  ),
                  Text(
                    '${bmi.toStringAsFixed(1)} - $bmiStatus',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: bmiColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }

  void _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate save delay
    await Future.delayed(const Duration(seconds: 2));

    // Update global user profile
    userProfile.name = _nameController.text.trim();
    userProfile.email = _emailController.text.trim();
    userProfile.phone = _phoneController.text.trim();
    userProfile.age = _ageController.text.trim();
    userProfile.weight = _weightController.text.trim();
    userProfile.height = _heightController.text.trim();
    userProfile.bloodType = _selectedBloodType;
    userProfile.disease = _selectedDisease;
    userProfile.medication = _medicationController.text.trim();
    userProfile.doctor = _doctorController.text.trim();

    setState(() => _isLoading = false);

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('บันทึกข้อมูลโปรไฟล์เรียบร้อยแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        action: SnackBarAction(
          label: 'ปิด',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );

    // Go back to profile screen with result
    Navigator.pop(context, true); // ส่ง true กลับไปเพื่อบอกว่าบันทึกสำเร็จ
  }
}

// ===== CARB CALCULATOR SCREEN =====
// ===== KIDNEY MAIN SCREEN =====
class KidneyMainScreen extends StatefulWidget {
  const KidneyMainScreen({Key? key}) : super(key: key);

  @override
  State<KidneyMainScreen> createState() => _KidneyMainScreenState();
}

class _KidneyMainScreenState extends State<KidneyMainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    KidneyHomeScreen(),
    KidneyNutritionScreen(),
    KidneyWaterTrackingScreen(),
    KidneyLabResultsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_rounded, 'หน้าหลัก'),
                _buildNavItem(1, Icons.restaurant_rounded, 'โภชนาการ'),
                _buildNavItem(2, Icons.water_drop_rounded, 'น้ำ'),
                _buildNavItem(3, Icons.science_rounded, 'ผลแลป'),
                _buildNavItem(4, Icons.person_rounded, 'โปรไฟล์'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? Theme.of(context).colorScheme.primaryContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                size: 22,
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected
                      ? Theme.of(context).colorScheme.onPrimaryContainer
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== KIDNEY HOME SCREEN =====
class KidneyHomeScreen extends StatelessWidget {
  const KidneyHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'ดูแลไต',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_rounded,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF4ECDC4),
                    const Color(0xFF44A08D),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4ECDC4).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ดูแลไตให้แข็งแรง! 💧',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'ควบคุมโซเดียม โปรตีน และดื่มน้ำเพียงพอ',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.water_drop_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Today's Summary
            Text(
              'สรุปวันนี้',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            // Stats Grid for Kidney
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.6,
              children: const [
                _KidneyStatsCard(
                  title: 'โซเดียม',
                  value: '1,200',
                  target: '< 2,000 mg',
                  icon: Icons.grain_rounded,
                  progress: 0.6,
                  color: Color(0xFFE74C3C),
                ),
                _KidneyStatsCard(
                  title: 'โปรตีน',
                  value: '45',
                  target: '< 50 g',
                  icon: Icons.fitness_center_rounded,
                  progress: 0.9,
                  color: Color(0xFF9B59B6),
                ),
                _KidneyStatsCard(
                  title: 'น้ำดื่ม',
                  value: '1.5',
                  target: '2.0 L',
                  icon: Icons.water_drop_rounded,
                  progress: 0.75,
                  color: Color(0xFF3498DB),
                ),
                _KidneyStatsCard(
                  title: 'ฟอสฟอรัส',
                  value: '800',
                  target: '< 1,000 mg',
                  icon: Icons.science_rounded,
                  progress: 0.8,
                  color: Color(0xFFF39C12),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Quick Actions for Kidney
            Text(
              'เมนูด่วน',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _KidneyQuickAction(
                  title: 'อาหารโซเดียมต่ำ',
                  icon: Icons.restaurant_menu_rounded,
                  color: const Color(0xFF1ABC9C),
                  onTap: () => _showLowSodiumFoodDialog(context),
                ),
                _KidneyQuickAction(
                  title: 'คำนวณโปรตีน',
                  icon: Icons.calculate_rounded,
                  color: const Color(0xFFE67E22),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProteinCalculatorScreen()),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  static void _showLowSodiumFoodDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.restaurant_menu_rounded, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            const Text('อาหารโซเดียมต่ำ'),
          ],
        ),
        content: const Text(
          'อาหารแนะนำสำหรับผู้ป่วยไต\n\n'
              '🥬 ผักใบเขียว (ผักคะน้า, บล็อกโคลี่)\n'
              '🍎 ผลไม้สด (แอปเปิ้ล, ส้ม)\n'
              '🐟 ปลาสดย่าง (ไม่ใส่เกลือ)\n'
              '🍚 ข้าวขาวต้มจืด\n'
              '🥛 นมจืด (ไม่เติมน้ำตาล)',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }
}

// ===== KIDNEY STATS CARD =====
class _KidneyStatsCard extends StatelessWidget {
  final String title;
  final String value;
  final String target;
  final IconData icon;
  final double progress;
  final Color color;

  const _KidneyStatsCard({
    required this.title,
    required this.value,
    required this.target,
    required this.icon,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: color, size: 14),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Text(
            '/ $target',
            style: TextStyle(
              fontSize: 9,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            borderRadius: BorderRadius.circular(2),
            minHeight: 3,
          ),
        ],
      ),
    );
  }
}

// ===== KIDNEY QUICK ACTION =====
class _KidneyQuickAction extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _KidneyQuickAction({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.grey.withOpacity(0.1),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== PROTEIN CALCULATOR SCREEN =====
class ProteinCalculatorScreen extends StatefulWidget {
  const ProteinCalculatorScreen({Key? key}) : super(key: key);

  @override
  State<ProteinCalculatorScreen> createState() => _ProteinCalculatorScreenState();
}
// ===== KIDNEY NUTRITION SCREEN =====
class KidneyNutritionScreen extends StatefulWidget {
  const KidneyNutritionScreen({Key? key}) : super(key: key);

  @override
  State<KidneyNutritionScreen> createState() => _KidneyNutritionScreenState();
}
// ===== KIDNEY WATER TRACKING SCREEN =====
class KidneyWaterTrackingScreen extends StatefulWidget {
  const KidneyWaterTrackingScreen({Key? key}) : super(key: key);

  @override
  State<KidneyWaterTrackingScreen> createState() => _KidneyWaterTrackingScreenState();
}
// ===== KIDNEY LAB RESULTS SCREEN =====
class KidneyLabResultsScreen extends StatefulWidget {
  const KidneyLabResultsScreen({Key? key}) : super(key: key);

  @override
  State<KidneyLabResultsScreen> createState() => _KidneyLabResultsScreenState();
}

class _KidneyLabResultsScreenState extends State<KidneyLabResultsScreen> {
  final TextEditingController _creatinineController = TextEditingController();
  final TextEditingController _bunController = TextEditingController();
  final TextEditingController _gfrController = TextEditingController();

  List<Map<String, dynamic>> labHistory = [
    {
      'creatinine': 1.2,
      'bun': 15,
      'gfr': 55,
      'date': DateTime.now().subtract(const Duration(days: 30)),
    },
    {
      'creatinine': 1.1,
      'bun': 14,
      'gfr': 58,
      'date': DateTime.now().subtract(const Duration(days: 60)),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'ผลตรวจไต',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current Status Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF8E44AD),
                    const Color(0xFF3F82D9),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'สถานะการทำงานของไต',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.science_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (labHistory.isNotEmpty) ...[
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabStat('Creatinine', '${labHistory.first['creatinine']}', 'mg/dL'),
                        ),
                        Expanded(
                          child: _buildLabStat('BUN', '${labHistory.first['bun']}', 'mg/dL'),
                        ),
                        Expanded(
                          child: _buildLabStat('GFR', '${labHistory.first['gfr']}', 'mL/min'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _getKidneyStatusMessage(labHistory.first['gfr']),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ] else
                    Text(
                      'ยังไม่มีข้อมูลผลตรวจ',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Add New Lab Result
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF8E44AD).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.add_circle_rounded,
                          color: const Color(0xFF8E44AD),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'เพิ่มผลตรวจใหม่',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Creatinine Input
                  Text(
                    'Creatinine (mg/dL)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _creatinineController,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText: 'เช่น 1.2',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.science_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      helperText: 'ค่าปกติ: 0.6-1.2 mg/dL',
                    ),
                  ),

                  const SizedBox(height: 16),

                  // BUN Input
                  Text(
                    'BUN (mg/dL)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _bunController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'เช่น 15',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.bloodtype_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      helperText: 'ค่าปกติ: 7-20 mg/dL',
                    ),
                  ),

                  const SizedBox(height: 16),

                  // GFR Input
                  Text(
                    'GFR (mL/min/1.73m²)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _gfrController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'เช่น 60',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.water_drop_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      helperText: 'ค่าปกติ: >90 mL/min/1.73m²',
                    ),
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _addLabResult,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF8E44AD),
                      ),
                      child: const Text('บันทึกผลตรวจ'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Lab History
            Text(
              'ประวัติผลตรวจ',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            if (labHistory.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.science_outlined,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ยังไม่มีประวัติผลตรวจ',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...labHistory.map((record) => _buildLabHistoryItem(record)).toList(),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildLabStat(String title, String value, String unit) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          unit,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildLabHistoryItem(Map<String, dynamic> record) {
    final double creatinine = record['creatinine'];
    final int bun = record['bun'];
    final int gfr = record['gfr'];
    final DateTime date = record['date'];
    final status = _getGFRStatus(gfr);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (status['color'] as Color).withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: status['color'] as Color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          status['icon'] as IconData,
                          color: status['color'] as Color,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          status['message'] as String,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: status['color'] as Color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildLabValue('Creatinine', '$creatinine', 'mg/dL'),
                        const SizedBox(width: 16),
                        _buildLabValue('BUN', '$bun', 'mg/dL'),
                        const SizedBox(width: 16),
                        _buildLabValue('GFR', '$gfr', 'mL/min'),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatLabDate(date),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    _formatLabTime(date),
                    style: TextStyle(
                      fontSize: 10,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLabValue(String label, String value, String unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          '$value $unit',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _getKidneyStatusMessage(int gfr) {
    if (gfr >= 90) {
      return '✅ การทำงานของไตปกติดี';
    } else if (gfr >= 60) {
      return '⚠️ การทำงานของไตลดลงเล็กน้อย ควรติดตาม';
    } else if (gfr >= 30) {
      return '🔶 การทำงานของไตลดลงปานกลาง ควรระวัง';
    } else if (gfr >= 15) {
      return '🔴 การทำงานของไตลดลงมาก ต้องรักษา';
    } else {
      return '🚨 ไตวายระยะสุดท้าย ต้องล้างไตหรือปลูกถ่าย';
    }
  }

  Map<String, dynamic> _getGFRStatus(int gfr) {
    if (gfr >= 90) {
      return {
        'color': Colors.green,
        'message': 'ปกติดี',
        'icon': Icons.check_circle_rounded,
      };
    } else if (gfr >= 60) {
      return {
        'color': Colors.orange,
        'message': 'ลดลงเล็กน้อย',
        'icon': Icons.warning_rounded,
      };
    } else if (gfr >= 30) {
      return {
        'color': Colors.deepOrange,
        'message': 'ลดลงปานกลาง',
        'icon': Icons.error_rounded,
      };
    } else if (gfr >= 15) {
      return {
        'color': Colors.red,
        'message': 'ลดลงมาก',
        'icon': Icons.priority_high_rounded,
      };
    } else {
      return {
        'color': Colors.red[900]!,
        'message': 'ไตวายระยะสุดท้าย',
        'icon': Icons.dangerous_rounded,
      };
    }
  }

  String _formatLabDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} วันที่แล้ว';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ชั่วโมงที่แล้ว';
    } else {
      return 'เมื่อสักครู่';
    }
  }

  String _formatLabTime(DateTime dateTime) {
    final months = [
      'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
      'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'
    ];
    return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year + 543}';
  }

  void _addLabResult() {
    final String creatinineText = _creatinineController.text.trim();
    final String bunText = _bunController.text.trim();
    final String gfrText = _gfrController.text.trim();

    if (creatinineText.isEmpty || bunText.isEmpty || gfrText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final double? creatinine = double.tryParse(creatinineText);
    final int? bun = int.tryParse(bunText);
    final int? gfr = int.tryParse(gfrText);

    if (creatinine == null || bun == null || gfr == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกตัวเลขที่ถูกต้อง'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final newRecord = {
      'creatinine': creatinine,
      'bun': bun,
      'gfr': gfr,
      'date': DateTime.now(),
    };

    setState(() {
      labHistory.insert(0, newRecord);
      if (labHistory.length > 10) {
        labHistory.removeLast();
      }
    });

    final status = _getGFRStatus(gfr);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('บันทึกผลตรวจ GFR $gfr mL/min เรียบร้อยแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: status['color'] as Color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    _creatinineController.clear();
    _bunController.clear();
    _gfrController.clear();
  }
}

class _KidneyWaterTrackingScreenState extends State<KidneyWaterTrackingScreen> with TickerProviderStateMixin {

  double dailyGoal = 2000; // ml
  late AnimationController _animationController;
  late Animation<double> _animation;

  List<Map<String, dynamic>> waterHistory = [
    {'amount': 250, 'time': '08:00', 'type': 'น้ำเปล่า'},
    {'amount': 300, 'time': '10:30', 'type': 'น้ำเปล่า'},
    {'amount': 200, 'time': '12:00', 'type': 'น้ำซุป'},
    {'amount': 250, 'time': '14:00', 'type': 'น้ำเปล่า'},
    {'amount': 500, 'time': '16:30', 'type': 'น้ำเปล่า'},
  ];
  double get currentWaterIntake {
    return waterHistory.fold(0.0, (sum, record) => sum + (record['amount'] as num).toDouble());
  }
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0,
      end: currentWaterIntake / dailyGoal,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'ติดตามการดื่มน้ำ',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
// Water Progress Circle
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.water_drop_rounded,
                        color: const Color(0xFF3498DB),
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'เป้าหมายการดื่มน้ำวันนี้',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Circular Progress Indicator
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Background Circle
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF3498DB).withOpacity(0.1),
                          ),
                        ),
                        // Progress Circle
                        SizedBox(
                          width: 180,
                          height: 180,
                          child: AnimatedBuilder(
                            animation: _animation,
                            builder: (context, child) {
                              return CircularProgressIndicator(
                                value: _animation.value.clamp(0.0, 1.0),
                                strokeWidth: 10,
                                backgroundColor: const Color(0xFF3498DB).withOpacity(0.1),
                                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3498DB)),
                              );
                            },
                          ),
                        ),
                        // Center Text
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${currentWaterIntake.toInt()}',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF3498DB),
                              ),
                            ),
                            Text(
                              '/ ${dailyGoal.toInt()} ml',
                              style: TextStyle(
                                fontSize: 14,
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${((currentWaterIntake / dailyGoal) * 100).round()}%',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3498DB),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: currentWaterIntake >= dailyGoal
                          ? Colors.green.withOpacity(0.1)
                          : const Color(0xFF3498DB).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      currentWaterIntake >= dailyGoal
                          ? '🎉 ยินดีด้วย! คุณดื่มน้ำครบตามเป้าหมายแล้ว'
                          : '💧 เหลืออีก ${(dailyGoal - currentWaterIntake).toInt()} ml เพื่อให้ครบเป้าหมาย',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: currentWaterIntake >= dailyGoal
                            ? Colors.green[700]
                            : const Color(0xFF3498DB),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Quick Add Water Buttons
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'เพิ่มการดื่มน้ำ',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickAddButton('100ml', 100, '💧'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildQuickAddButton('250ml', 250, '🥛'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildQuickAddButton('500ml', 500, '🍼'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickAddButton('น้ำซุป', 200, '🍲'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildQuickAddButton('ชา/กาแฟ', 150, '☕'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildQuickAddButton('อื่นๆ', 0, '➕'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Water History
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'ประวัติการดื่มน้ำวันนี้',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${waterHistory.length} ครั้ง',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (waterHistory.isEmpty)
                    Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.water_drop_outlined,
                            size: 48,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'ยังไม่มีการบันทึกการดื่มน้ำ',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...waterHistory.reversed.map((record) => _buildWaterHistoryItem(record)).toList(),
                ],
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddButton(String label, int amount, String emoji) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => amount > 0 ? _addWater(amount, label) : _showCustomAmountDialog(),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF3498DB).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF3498DB).withOpacity(0.2),
            ),
          ),
          child: Column(
            children: [
              Text(
                emoji,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3498DB),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWaterHistoryItem(Map<String, dynamic> record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF3498DB).withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 30,
            decoration: BoxDecoration(
              color: const Color(0xFF3498DB),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            Icons.water_drop_rounded,
            color: const Color(0xFF3498DB),
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record['amount']} ml - ${record['type']}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'เวลา ${record['time']}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _deleteWaterRecord(record),
            icon: Icon(
              Icons.delete_outline_rounded,
              color: Theme.of(context).colorScheme.error,
              size: 18,
            ),
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: const EdgeInsets.all(4),
          ),
        ],
      ),
    );
  }

  void _addWater(int amount, String type) {
    final now = DateTime.now();
    final timeString = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      waterHistory.add({
        'amount': amount,
        'time': timeString,
        'type': type,
      });
    });

    // Update animation with proper bounds checking
    final newProgress = (currentWaterIntake / dailyGoal).clamp(0.0, 1.0);
    _animation = Tween<double>(
      begin: _animation.value,
      end: newProgress,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.reset();
    _animationController.forward();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('เพิ่มการดื่มน้ำ $amount ml ($type) เรียบร้อยแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF3498DB),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showCustomAmountDialog() {
    final TextEditingController amountController = TextEditingController();
    final TextEditingController typeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('เพิ่มปริมาณน้ำ'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'ปริมาณ (ml)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: typeController,
              decoration: InputDecoration(
                labelText: 'ประเภท (เช่น น้ำเปล่า, น้ำผลไม้)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          FilledButton(
            onPressed: () {
              final amount = int.tryParse(amountController.text);
              if (amount != null && amount > 0 && typeController.text.isNotEmpty) {
                _addWater(amount, typeController.text);
                Navigator.pop(context);
              }
            },
            child: const Text('เพิ่ม'),
          ),
        ],
      ),
    );
  }

  void _deleteWaterRecord(Map<String, dynamic> record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('ยืนยันการลบ'),
        content: Text('ต้องการลบการดื่มน้ำ ${record['amount']} ml เวลา ${record['time']} ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                waterHistory.remove(record);
              });

              // Update animation with proper bounds checking
              final newProgress = (currentWaterIntake / dailyGoal).clamp(0.0, 1.0);
              _animation = Tween<double>(
                begin: _animation.value,
                end: newProgress,
              ).animate(CurvedAnimation(
                parent: _animationController,
                curve: Curves.easeInOut,
              ));

              _animationController.reset();
              _animationController.forward();

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบการดื่มน้ำ ${record['amount']} ml เรียบร้อยแล้ว'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _KidneyNutritionScreenState extends State<KidneyNutritionScreen> {
  final TextEditingController _foodController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedMeal = 'เช้า';

  List<Map<String, Object>> todayMeals = [
    <String, Object>{
      'meal': 'เช้า',
      'foods': <Map<String, Object>>[
        <String, Object>{'name': 'ข้าวต้มจืด', 'sodium': 20, 'protein': 8, 'phosphorus': 50},
        <String, Object>{'name': 'ไข่ต้ม', 'sodium': 60, 'protein': 6, 'phosphorus': 100},
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'บันทึกโภชนาการ',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nutrition Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF4ECDC4),
                    const Color(0xFF44A08D),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildNutritionStat('โซเดียม', '1,200', '2,000 mg', 0.6),
                  ),
                  Container(width: 1, height: 40, color: Colors.white24),
                  Expanded(
                    child: _buildNutritionStat('โปรตีน', '45', '50 g', 0.9),
                  ),
                  Container(width: 1, height: 40, color: Colors.white24),
                  Expanded(
                    child: _buildNutritionStat('ฟอสฟอรัส', '800', '1,000 mg', 0.8),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Add Food Form
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4ECDC4).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.add_circle_rounded,
                          color: const Color(0xFF4ECDC4),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'เพิ่มอาหารใหม่',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Meal Selection
                  Text(
                    'มื้ออาหาร',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedMeal,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: ['เช้า', 'กลางวัน', 'เย็น', 'ว่าง'].map((meal) {
                        return DropdownMenuItem(
                          value: meal,
                          child: Text('มื้อ$meal'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedMeal = value);
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Food Name Input
                  Text(
                    'ชื่ออาหาร',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _foodController,
                    decoration: InputDecoration(
                      hintText: 'เช่น ข้าวต้มจืด, ปลาต้มจืด',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.restaurant_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Amount Input
                  Text(
                    'ปริมาณ (กรัม)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '100',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.scale_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _addFood,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF4ECDC4),
                      ),
                      child: const Text('เพิ่มอาหาร'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Today's Meals
            Text(
              'อาหารวันนี้',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            if (todayMeals.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.restaurant_menu_rounded,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ยังไม่มีการบันทึกอาหาร',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...todayMeals.map((meal) => _buildKidneyMealSection(meal)).toList(),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionStat(String title, String value, String target, double progress) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          '/ $target',
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.white.withOpacity(0.2),
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
          borderRadius: BorderRadius.circular(2),
          minHeight: 2,
        ),
      ],
    );
  }

  Widget _buildKidneyMealSection(Map<String, Object> meal) {
    final List<Map<String, Object>> foods = meal['foods'] as List<Map<String, Object>>;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF4ECDC4).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'มื้อ${meal['meal']}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4ECDC4),
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${foods.length} รายการ',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...foods.map((food) => _buildKidneyFoodItem(food, meal['meal'] as String)).toList(),
        ],
      ),
    );
  }

  Widget _buildKidneyFoodItem(Map<String, Object> food, String mealType) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food['name'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '🧂 ${food['sodium']} mg • 🥩 ${food['protein']} g • ⚡ ${food['phosphorus']} mg',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _deleteKidneyFoodItem(food['name'] as String, mealType),
            icon: Icon(
              Icons.delete_rounded,
              color: Theme.of(context).colorScheme.error,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  void _addFood() {
    final String foodName = _foodController.text.trim();
    final String amountText = _amountController.text.trim();

    if (foodName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกชื่ออาหาร'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (amountText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกปริมาณอาหาร'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final double? amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกปริมาณที่ถูกต้อง'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final Map<String, Object> newFood = {
      'name': foodName,
      'sodium': (amount * 2).round(), // ประมาณ 2mg sodium ต่อกรัม
      'protein': (amount * 0.1).round(), // ประมาณ 0.1g protein ต่อกรัม
      'phosphorus': (amount * 1).round(), // ประมาณ 1mg phosphorus ต่อกรัม
    };

    setState(() {
      int mealIndex = -1;
      for (int i = 0; i < todayMeals.length; i++) {
        if (todayMeals[i]['meal'] == _selectedMeal) {
          mealIndex = i;
          break;
        }
      }

      if (mealIndex != -1) {
        (todayMeals[mealIndex]['foods'] as List<Map<String, Object>>).add(newFood);
      } else {
        todayMeals.add({
          'meal': _selectedMeal,
          'foods': [newFood],
        });
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('เพิ่ม "$foodName" ในมื้อ$_selectedMeal เรียบร้อยแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF4ECDC4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    _foodController.clear();
    _amountController.clear();
  }

  void _deleteKidneyFoodItem(String foodName, String mealType) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('ยืนยันการลบ'),
        content: Text('ต้องการลบ "$foodName" ออกจากมื้อ$mealType ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                int mealIndex = todayMeals.indexWhere((meal) => meal['meal'] == mealType);
                if (mealIndex != -1) {
                  final List<Map<String, Object>> foods =
                  todayMeals[mealIndex]['foods'] as List<Map<String, Object>>;
                  foods.removeWhere((food) => food['name'] == foodName);
                  if (foods.isEmpty) {
                    todayMeals.removeAt(mealIndex);
                  }
                }
              });

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบ "$foodName" เรียบร้อยแล้ว'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _ProteinCalculatorScreenState extends State<ProteinCalculatorScreen> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _proteinPerKgController = TextEditingController(text: '0.8');
  String _result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'คำนวณโปรตีน',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Calculator Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE67E22).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.calculate_rounded,
                          color: Color(0xFFE67E22),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'คำนวณปริมาณโปรตีนที่เหมาะสม',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFE67E22),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'น้ำหนักตัว (กิโลกรัม)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '65',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.monitor_weight_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      suffixText: 'kg',
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'โปรตีนต่อน้ำหนัก (กรัม/กก.)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _proteinPerKgController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText: '0.8',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.fitness_center_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      suffixText: 'g/kg',
                      helperText: 'ผู้ป่วยไต: 0.6-0.8 g/kg, ปกติ: 0.8-1.0 g/kg',
                      helperMaxLines: 2,
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _calculateProtein,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFE67E22),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'คำนวณโปรตีน',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Result Card
            if (_result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFE67E22).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFE67E22).withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: const Color(0xFFE67E22),
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'ผลลัพธ์',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFE67E22),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _result,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFE67E22),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // Protein Food Examples Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.restaurant_rounded,
                          color: Colors.blue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'ตัวอย่างอาหารโปรตีน',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '🥩 เนื้อไก่ (100g) = 25g โปรตีน\n'
                        '🐟 ปลาซาบะ (100g) = 20g โปรตีน\n'
                        '🥚 ไข่ไก่ 1 ฟอง = 6g โปรตีน\n'
                        '🥛 นมถั่วเหลือง (200ml) = 7g โปรตีน\n'
                        '🧀 เต้าหู้ (100g) = 8g โปรตีน',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Warning Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.orange.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_rounded,
                        color: Colors.orange,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'คำแนะนำ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• ผลการคำนวณเป็นข้อมูลประกอบการพิจารณา\n'
                        '• ควรปรึกษาแพทย์เพื่อกำหนดปริมาณที่เหมาะสม\n'
                        '• ผู้ป่วยไตควรจำกัดโปรตีนตามคำแนะนำแพทย์',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.orange[700],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  void _calculateProtein() {
    final double weight = double.tryParse(_weightController.text) ?? 0;
    final double proteinPerKg = double.tryParse(_proteinPerKgController.text) ?? 0.8;

    if (weight > 0 && proteinPerKg > 0) {
      final double protein = weight * proteinPerKg;
      setState(() {
        _result = '🥩 โปรตีนที่ควรรับประทาน: ${protein.toStringAsFixed(1)} กรัม/วัน\n\n'
            '📋 จากน้ำหนัก ${weight.toStringAsFixed(1)} กก. × ${proteinPerKg.toStringAsFixed(1)} กรัม/กก.\n\n'
            '💡 แบ่งรับประทานตลอดทั้งวัน ประมาณ ${(protein/3).toStringAsFixed(1)} กรัม/มื้อ';
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }
}
class CarbCalculatorScreen extends StatefulWidget {
  const CarbCalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CarbCalculatorScreen> createState() => _CarbCalculatorScreenState();
}

class _CarbCalculatorScreenState extends State<CarbCalculatorScreen> {
  final TextEditingController _carbController = TextEditingController();
  final TextEditingController _insulinRatioController = TextEditingController(text: '15');
  String _result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'เครื่องคิดเลขคาร์บ',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Calculator Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.calculate_rounded,
                          color: Color(0xFF10B981),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'คำนวณอินซูลินจากคาร์บ',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF10B981),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'อัตราส่วน Insulin:Carb (กรัมคาร์บต่อ 1 หน่วยอินซูลิน)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _insulinRatioController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '15',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      suffixText: 'g/unit',
                      helperText: 'ค่าเฉลี่ยคือ 10-20 กรัมต่อหน่วย',
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'ปริมาณคาร์โบไฮเดรต (กรัม)',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _carbController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '50',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      suffixText: 'g',
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _calculateInsulin,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                      ),
                      child: const Text('คำนวณอินซูลิน'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Result Card
            if (_result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'ผลลัพธ์',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _result,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // Warning Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.warning_rounded,
                        color: Theme.of(context).colorScheme.onErrorContainer,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'คำแนะนำและข้อควรระวัง',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onErrorContainer,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '⚠️ ผลการคำนวณเป็นเพียงข้อมูลประกอบการพิจารณา\n'
                        '🩺 ควรปรึกษาแพทย์เพื่อกำหนดอัตราส่วนที่เหมาะสม\n'
                        '📊 ตรวจระดับน้ำตาลก่อนและหลังรับประทานอาหาร',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  void _calculateInsulin() {
    final double carbs = double.tryParse(_carbController.text) ?? 0;
    final double ratio = double.tryParse(_insulinRatioController.text) ?? 15.0;

    if (carbs > 0 && ratio > 0) {
      final double insulin = carbs / ratio;
      setState(() {
        _result = '💉 อินซูลินที่ควรฉีด: ${insulin.toStringAsFixed(1)} หน่วย\n'
            '📋 จากคาร์บ ${carbs.toStringAsFixed(1)} กรัม ด้วยอัตราส่วน 1:${ratio.toStringAsFixed(0)}';
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }
}
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _emailSent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'ลืมรหัสผ่าน',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.tertiary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(
                      _emailSent ? Icons.mark_email_read_rounded : Icons.lock_reset_rounded,
                      color: Colors.white,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _emailSent ? 'ส่งอีเมลแล้ว!' : 'ลืมรหัสผ่าน?',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _emailSent
                          ? 'เราได้ส่งลิงก์รีเซ็ตรหัสผ่านไปยังอีเมลของคุณแล้ว'
                          : 'กรอกอีเมลเพื่อรับลิงก์รีเซ็ตรหัสผ่าน',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              if (!_emailSent) ...[
                // Email Input Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'อีเมลที่ใช้สมัครสมาชิก',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'example@email.com',
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(
                            Icons.email_rounded,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณากรอกอีเมล';
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            return 'รูปแบบอีเมลไม่ถูกต้อง';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      // Send Reset Link Button
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _isLoading ? null : _sendResetLink,
                          child: _isLoading
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                              : const Text(
                            'ส่งลิงก์รีเซ็ตรหัสผ่าน',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                // Success Message and Actions
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.green.withOpacity(0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green,
                        size: 48,
                      ),
                      const SizedBox(height: 16),

                      Text(
                        'ตรวจสอบอีเมลของคุณ',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 8),

                      Text(
                        'เราได้ส่งลิงก์รีเซ็ตรหัสผ่านไปยัง\n${_emailController.text}\n\nกรุณาตรวจสอบกล่องจดหมายและโฟลเดอร์สแปมด้วย',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.green[700],
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 24),

                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _sendResetLink,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.green,
                                side: const BorderSide(color: Colors.green),
                              ),
                              child: const Text('ส่งอีกครั้ง'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: () => Navigator.pop(context),
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              child: const Text('กลับไปเข้าสู่ระบบ'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // Help Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.blue.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.help_outline_rounded,
                          color: Colors.blue,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'ต้องการความช่วยเหลือ?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '📧 อีเมล: support@balancehealthy.com\n'
                          '📞 โทรศัพท์: 02-123-4567\n'
                          '⏰ เวลาทำการ: จันทร์-ศุกร์ 9:00-18:00',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.blue[700],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  void _sendResetLink() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // จำลองการส่งอีเมล (ในระบบจริงจะเรียก API)
      await _sendPasswordResetEmail(_emailController.text);

      setState(() {
        _isLoading = false;
        _emailSent = true;
      });

      // แสดงข้อความสำเร็จ
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('ส่งลิงก์รีเซ็ตรหัสผ่านไปยัง ${_emailController.text} เรียบร้อยแล้ว'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );

    } catch (e) {
      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('เกิดข้อผิดพลาด: ${e.toString()}'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  // ฟังก์ชันจำลองการส่งอีเมล
  Future<void> _sendPasswordResetEmail(String email) async {
    // จำลองการเรียก API
    await Future.delayed(const Duration(seconds: 2));

    print('ส่งอีเมลรีเซ็ตรหัสผ่านไปยัง: $email');

    // ตรวจสอบผลลัพธ์
    if (email.isEmpty) {
      throw Exception('ไม่พบอีเมลนี้ในระบบ');
    }
  }
}