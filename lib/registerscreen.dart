import 'dart:ui';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  // ฟิลด์/สถานะ
  String? selectedRole = 'พยาบาล';
  final TextEditingController _idCtrl = TextEditingController();
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _usernameCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _exiting = false;

  // โทนสีหลัก
  static const Color kDeepPurple = Color(0xFF5B2EFF);
  static const Color kPurple = Color(0xFF8C6CFF);
  static const Color kLavender = Color(0xFFEDE9FF);

  // Animations
  late final AnimationController _inCtrl;
  late final AnimationController _outCtrl;

  late final Animation<Offset> _titleSlideIn;
  late final Animation<double> _titleFadeIn;
  late final Animation<Offset> _titleSlideOut;
  late final Animation<double> _titleFadeOut;

  @override
  void initState() {
    super.initState();

    _inCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
    final inCurve = CurvedAnimation(parent: _inCtrl, curve: Curves.easeOutBack);
    _titleSlideIn = Tween<Offset>(
      begin: const Offset(-1.2, 0),
      end: Offset.zero,
    ).animate(inCurve);
    _titleFadeIn = CurvedAnimation(parent: _inCtrl, curve: Curves.easeOut);

    _outCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    final outCurve = CurvedAnimation(
      parent: _outCtrl,
      curve: Curves.easeInCubic,
    );
    _titleSlideOut = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(1.2, 0),
    ).animate(outCurve);
    _titleFadeOut = ReverseAnimation(
      CurvedAnimation(parent: _outCtrl, curve: Curves.easeIn),
    );

    // หน่วงก่อนเข้าเล็กน้อย
    Future.delayed(const Duration(milliseconds: 300), _inCtrl.forward);
  }

  @override
  void dispose() {
    _inCtrl.dispose();
    _outCtrl.dispose();
    _idCtrl.dispose();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('กำลังลงทะเบียน...')));

    // เล่น exit animation แล้วค่อยปิดหน้า/กลับหน้าก่อนหน้า
    setState(() => _exiting = true);
    await _outCtrl.forward();

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('ลงทะเบียนสำเร็จ!')));
    await Future.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // พื้นหลัง gradient + soft blobs
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-1, -1),
                end: Alignment(1, 1),
                colors: [Color(0xFFF7F5FF), Color(0xFFEDE9FF)],
              ),
            ),
          ),
          Positioned(
            top: -40,
            left: -30,
            child: _BlurCircle(
              diameter: 220,
              colors: [
                kPurple.withOpacity(0.28),
                kDeepPurple.withOpacity(0.18),
              ],
            ),
          ),
          Positioned(
            bottom: -20,
            right: -20,
            child: _BlurCircle(
              diameter: 260,
              colors: [
                kDeepPurple.withOpacity(0.22),
                kPurple.withOpacity(0.18),
              ],
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // AppBar แบบมินิมอล
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: kDeepPurple,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'ลงทะเบียนบุคลากร',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: kDeepPurple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // TITLE + sub
                  AnimatedBuilder(
                    animation: Listenable.merge([_inCtrl, _outCtrl]),
                    builder: (context, _) {
                      final slide = _exiting ? _titleSlideOut : _titleSlideIn;
                      final fade = _exiting ? _titleFadeOut : _titleFadeIn;

                      return FadeTransition(
                        opacity: fade,
                        child: SlideTransition(
                          position: slide,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ShaderMask(
                                shaderCallback:
                                    (r) => const LinearGradient(
                                      colors: [kDeepPurple, kPurple],
                                    ).createShader(r),
                                child: const Text(
                                  'สร้างบัญชีใหม่',
                                  style: TextStyle(
                                    color: Colors.white, // Shader ทับ
                                    fontSize: 32,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'กรุณากรอกข้อมูลให้ครบถ้วน',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.black87.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  // การ์ดฟอร์มแบบ glassmorphism
                  _GlassCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          _LabeledField(
                            controller: _idCtrl,
                            label: 'เลขประจำตัว',
                            hint: '',
                            icon: Icons.badge_rounded,
                          ),
                          const SizedBox(height: 14),
                          _LabeledField(
                            controller: _nameCtrl,
                            label: 'ชื่อ-นามสกุล',
                            hint: '',
                            icon: Icons.person_rounded,
                          ),
                          const SizedBox(height: 14),
                          _LabeledField(
                            controller: _phoneCtrl,
                            label: 'เบอร์โทรศัพท์',
                            hint: '',
                            keyboard: TextInputType.phone,
                            icon: Icons.phone_rounded,
                          ),
                          const SizedBox(height: 14),
                          _LabeledField(
                            controller: _emailCtrl,
                            label: 'อีเมล',
                            hint: '',
                            keyboard: TextInputType.emailAddress,
                            icon: Icons.alternate_email_rounded,
                            validator: (v) {
                              if (v == null || v.isEmpty)
                                return 'กรุณากรอก อีเมล';
                              final ok = RegExp(
                                r'^[^@]+@[^@]+\.[^@]+',
                              ).hasMatch(v);
                              return ok ? null : 'รูปแบบอีเมลไม่ถูกต้อง';
                            },
                          ),

                          const SizedBox(height: 18),

                          // ตำแหน่ง (ChoiceChip)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'ตำแหน่ง',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final role in const [
                                'พยาบาล',
                                'เจ้าหน้าที่แปล',
                              ])
                                ChoiceChip(
                                  label: Text(role),
                                  selected: selectedRole == role,
                                  onSelected:
                                      (sel) =>
                                          setState(() => selectedRole = role),
                                  selectedColor: kLavender,
                                  backgroundColor: Colors.white,
                                  labelStyle: TextStyle(
                                    color:
                                        selectedRole == role
                                            ? kDeepPurple
                                            : Colors.black87,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                      color:
                                          selectedRole == role
                                              ? kDeepPurple
                                              : kLavender,
                                      width: 1.4,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          _LabeledField(
                            controller: _usernameCtrl,
                            label: 'ชื่อผู้ใช้',
                            hint: 'username',
                            icon: Icons.account_circle_rounded,
                          ),
                          const SizedBox(height: 14),

                          _LabeledPasswordField(
                            controller: _passwordCtrl,
                            label: 'รหัสผ่าน',
                            hint: 'อย่างน้อย 6 ตัวอักษร',
                            obscure: _obscurePassword,
                            onToggle:
                                () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                            validator: (v) {
                              if (v == null || v.isEmpty)
                                return 'กรุณากรอก รหัสผ่าน';
                              if (v.length < 6)
                                return 'รหัสผ่านอย่างน้อย 6 ตัวอักษร';
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),

                          _LabeledPasswordField(
                            controller: _confirmCtrl,
                            label: 'ยืนยันรหัสผ่าน',
                            hint: 'กรอกรหัสผ่านอีกครั้ง',
                            obscure: _obscureConfirmPassword,
                            onToggle:
                                () => setState(
                                  () =>
                                      _obscureConfirmPassword =
                                          !_obscureConfirmPassword,
                                ),
                            validator: (v) {
                              if (v == null || v.isEmpty)
                                return 'กรุณากรอก ยืนยันรหัสผ่าน';
                              if (v != _passwordCtrl.text)
                                return 'รหัสผ่านไม่ตรงกัน';
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          _GradientButton(
                            text: 'ลงทะเบียน',
                            onTap: _exiting ? null : _submit,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Footer เล็ก ๆ
                  Center(
                    child: Opacity(
                      opacity: 0.7,
                      child: Text(
                        '© ${DateTime.now().year} YourApp — minimal • modern • purple',
                        style: theme.textTheme.bodySmall?.copyWith(
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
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

/// วงกลมเบลอ ๆ โทนม่วง
class _BlurCircle extends StatelessWidget {
  final double diameter;
  final List<Color> colors;

  const _BlurCircle({required this.diameter, required this.colors});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
        child: Container(
          width: diameter,
          height: diameter,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
    );
  }
}

/// การ์ดใส ๆ แบบ glassmorphism เบา ๆ
class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.65),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.6)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF5B2EFF).withOpacity(0.10),
                blurRadius: 24,
                spreadRadius: 2,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// TextField พร้อม label + icon + validation
class _LabeledField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType? keyboard;
  final IconData? icon;
  final String? Function(String?)? validator;

  const _LabeledField({
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboard,
    this.icon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(Radius.circular(14));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Material(
          elevation: 0,
          borderRadius: borderRadius,
          child: TextFormField(
            controller: controller,
            keyboardType: keyboard,
            validator:
                validator ??
                (v) => (v == null || v.isEmpty) ? 'กรุณากรอก $label' : null,
            decoration: InputDecoration(
              prefixIcon:
                  icon != null
                      ? Icon(icon, color: _RegisterScreenState.kDeepPurple)
                      : null,
              hintText: hint,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: BorderSide(
                  color: _RegisterScreenState.kLavender,
                  width: 1.2,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: BorderSide(
                  color: _RegisterScreenState.kDeepPurple,
                  width: 1.6,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Password field พร้อมโชว์/ซ่อน + validation
class _LabeledPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool obscure;
  final VoidCallback onToggle;
  final String? Function(String?)? validator;

  const _LabeledPasswordField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.obscure,
    required this.onToggle,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(Radius.circular(14));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Material(
          elevation: 0,
          borderRadius: borderRadius,
          child: TextFormField(
            controller: controller,
            obscureText: obscure,
            validator:
                validator ??
                (v) => (v == null || v.isEmpty) ? 'กรุณากรอก $label' : null,
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.lock_rounded,
                color: _RegisterScreenState.kDeepPurple,
              ),
              hintText: hint,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: BorderSide(
                  color: _RegisterScreenState.kLavender,
                  width: 1.2,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: BorderSide(
                  color: _RegisterScreenState.kDeepPurple,
                  width: 1.6,
                ),
              ),
              suffixIcon: IconButton(
                onPressed: onToggle,
                icon: Icon(
                  obscure ? Icons.visibility : Icons.visibility_off,
                  color: _RegisterScreenState.kDeepPurple,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ปุ่ม Gradient ม่วงแบบมินิมอล + กดเด้งเล็กน้อย
class _GradientButton extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;

  const _GradientButton({required this.text, this.onTap});

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pressCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 120),
  );
  late final Animation<double> _scale = Tween<double>(
    begin: 1.0,
    end: 0.98,
  ).animate(_pressCtrl);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapCancel: () => _pressCtrl.reverse(),
      onTapUp: (_) => _pressCtrl.reverse(),
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: [
                _RegisterScreenState.kDeepPurple,
                _RegisterScreenState.kPurple,
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(
                color: _RegisterScreenState.kDeepPurple.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            widget.text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }
}
