
import 'package:flutter/material.dart';

void main() {
  runApp(const ReconnectApp());
}

class ReconnectApp extends StatelessWidget {
  const ReconnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reconnect',
      theme: AppTheme.light,
      initialRoute: Routes.welcome,
      routes: Routes.map,
    );
  }
}

class Routes {
  static const welcome = '/';
  static const login = '/login';
  static const createAccount = '/create-account';
  static const forgotPassword = '/forgot-password';
  static const dashboard = '/dashboard';
  static const chat = '/chat';
  static const conversationHistory = '/conversation-history';
  static const review = '/review';
  static const reviewDeep = '/review-deep';
  static const submission1 = '/submission-step-1';
  static const submission2 = '/submission-step-2';
  static const submission3 = '/submission-step-3';
  static const reviewConfirmation = '/review-confirmation';
  static const reviewHistory = '/review-history';
  static const reviewDetail = '/review-detail';
  static const reviewDone = '/review-detail-done';
  static const programs = '/programs';
  static const programsContinued = '/programs-continued';
  static const program30 = '/program-30-days';
  static const programBreakup = '/program-breakup';
  static const programMarriage = '/program-marriage';
  static const programNoContact = '/program-no-contact';
  static const programSelfWorth = '/program-self-worth';
  static const profile = '/profile';
  static const profileContinued = '/profile-continued';
  static const personalInfo = '/personal-info';
  static const subscription = '/subscription';
  static const subscriptionDeep = '/subscription-deep';
  static const savedReflections = '/saved-reflections';
  static const insights = '/insights';
  static const notifications = '/notifications';
  static const privacySecurity = '/privacy-security';
  static const privacyPolicy = '/privacy-policy';
  static const privacyPolicyContinued = '/privacy-policy-continued';
  static const terms = '/terms';
  static const termsContinued = '/terms-continued';
  static const help = '/help';
  static const about = '/about';
  static const deleteAccount = '/delete-account';
  static const community = '/community';
  static const writeReflection = '/write-reflection';

  static Map<String, WidgetBuilder> get map => {
        welcome: (_) => const WelcomePage(),
        login: (_) => const LoginPage(),
        createAccount: (_) => const CreateAccountPage(),
        forgotPassword: (_) => const ForgotPasswordPage(),
        dashboard: (_) => const DashboardPage(),
        chat: (_) => const ChatPage(),
        conversationHistory: (_) => const ConversationHistoryPage(),
        review: (_) => const ReviewSelectionPage(),
        reviewDeep: (_) => const ReviewDeepPage(),
        submission1: (_) => const ReviewSubmissionStep1Page(),
        submission2: (_) => const ReviewSubmissionStep2Page(),
        submission3: (_) => const ReviewSubmissionStep3Page(),
        reviewConfirmation: (_) => const ReviewConfirmationPage(),
        reviewHistory: (_) => const ReviewHistoryPage(),
        reviewDetail: (_) => const ReviewDetailPage(),
        reviewDone: (_) => const ReviewDonePage(),
        programs: (_) => const ProgramsPage(),
        programsContinued: (_) => const ProgramsContinuedPage(),
        program30: (_) => ProgramDetailPage(data: ProgramData.thirty),
        programBreakup: (_) => ProgramDetailPage(data: ProgramData.breakup),
        programMarriage: (_) => ProgramDetailPage(data: ProgramData.marriage),
        programNoContact: (_) => ProgramDetailPage(data: ProgramData.noContact),
        programSelfWorth: (_) => ProgramDetailPage(data: ProgramData.selfWorth),
        profile: (_) => const ProfilePage(),
        profileContinued: (_) => const ProfileContinuedPage(),
        personalInfo: (_) => const PersonalInfoPage(),
        subscription: (_) => const SubscriptionPage(),
        subscriptionDeep: (_) => const SubscriptionDeepPage(),
        savedReflections: (_) => const SavedReflectionsPage(),
        insights: (_) => const InsightsPage(),
        notifications: (_) => const NotificationsPage(),
        privacySecurity: (_) => const PrivacySecurityPage(),
        privacyPolicy: (_) => const PrivacyPolicyPage(),
        privacyPolicyContinued: (_) => const PrivacyPolicyContinuedPage(),
        terms: (_) => const TermsPage(),
        termsContinued: (_) => const TermsContinuedPage(),
        help: (_) => const HelpCenterPage(),
        about: (_) => const AboutPage(),
        deleteAccount: (_) => const DeleteAccountPage(),
        community: (_) => const CommunityPage(),
        writeReflection: (_) => const WriteReflectionPage(),
      };
}

class AppColors {
  static const background = Color(0xFFFBF8F3);
  static const surface = Color(0xFFFFFDF9);
  static const plum = Color(0xFF4B155F);
  static const plum2 = Color(0xFF8B35B0);
  static const lavender = Color(0xFFF1EAF7);
  static const lavenderStrong = Color(0xFFE5D5EF);
  static const champagne = Color(0xFFFFF0D8);
  static const ink = Color(0xFF1B1024);
  static const muted = Color(0xFF8C7A97);
  static const green = Color(0xFF39C47C);
  static const danger = Color(0xFFE3435A);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Arial',
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.plum).copyWith(
        primary: AppColors.plum,
        secondary: AppColors.plum2,
        surface: AppColors.surface,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.ink, height: 1.05),
        headlineMedium: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppColors.ink, height: 1.12),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.ink, height: 1.18),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.ink, height: 1.2),
        bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.ink, height: 1.45),
        bodyMedium: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500, color: AppColors.muted, height: 1.45),
        labelLarge: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.ink),
        labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted),
      ),
    );
  }
}

TextStyle get h1 => const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.ink, height: 1.12);
TextStyle get h2 => const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.ink, height: 1.15);
TextStyle get body => const TextStyle(fontSize: 14, color: AppColors.muted, fontWeight: FontWeight.w500, height: 1.42);
TextStyle get small => const TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w600, height: 1.35);

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.child,
    this.bottomIndex,
    this.showBack = false,
    this.title,
    this.padding = const EdgeInsets.fromLTRB(22, 20, 22, 24),
  });

  final Widget child;
  final int? bottomIndex;
  final bool showBack;
  final String? title;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFCFAF6), Color(0xFFF7F2EA)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              if (showBack || title != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                  child: Row(
                    children: [
                      if (showBack) BackCircle(),
                      if (showBack) const SizedBox(width: 12),
                      if (title != null) Expanded(child: Text(title!, style: h2)),
                    ],
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: padding.copyWith(bottom: padding.bottom + (bottomIndex == null ? 24 : 12)),
                  child: child,
                ),
              ),
              if (bottomIndex != null) BottomNav(currentIndex: bottomIndex!),
            ],
          ),
        ),
      ),
    );
  }
}

class BackCircle extends StatelessWidget {
  const BackCircle({super.key});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.maybePop(context),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: AppColors.plum),
      ),
    );
  }
}

class PremiumCard extends StatelessWidget {
  const PremiumCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.margin = const EdgeInsets.only(bottom: 14),
    this.color = AppColors.surface,
    this.onTap,
    this.radius = 24,
  });

  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final Color color;
  final VoidCallback? onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white.withOpacity(.8)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 22, offset: const Offset(0, 12)),
        ],
      ),
      child: child,
    );
    if (onTap == null) return card;
    return InkWell(borderRadius: BorderRadius.circular(radius), onTap: onTap, child: card);
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, this.onTap});
  final String label;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [AppColors.plum, AppColors.plum2]),
          boxShadow: [BoxShadow(color: AppColors.plum.withOpacity(.22), blurRadius: 18, offset: const Offset(0, 9))],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Center(child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14))),
          ),
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({super.key, required this.label, this.onTap});
  final String label;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: BorderSide(color: AppColors.lavenderStrong),
          foregroundColor: AppColors.plum,
          backgroundColor: Colors.white.withOpacity(.36),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
    );
  }
}

class SoftIcon extends StatelessWidget {
  const SoftIcon(this.icon, {super.key, this.color = AppColors.plum, this.bg = AppColors.lavender, this.size = 20});
  final IconData icon;
  final Color color;
  final Color bg;
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Icon(icon, color: color, size: size),
    );
  }
}

class ChipPill extends StatelessWidget {
  const ChipPill(this.label, {super.key, this.selected = false});
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      margin: const EdgeInsets.only(right: 8, bottom: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.plum : AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: selected ? AppColors.plum : AppColors.lavenderStrong),
      ),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: selected ? Colors.white : AppColors.plum)),
    );
  }
}

class Badge extends StatelessWidget {
  const Badge(this.label, {super.key, this.color = AppColors.lavender, this.textColor = AppColors.plum});
  final String label;
  final Color color;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)),
      child: Text(label, style: TextStyle(fontSize: 10, color: textColor, fontWeight: FontWeight.w800)),
    );
  }
}

class AppInput extends StatelessWidget {
  const AppInput({super.key, required this.hint, this.maxLines = 1, this.icon});
  final String hint;
  final int maxLines;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: AppColors.lavender.withOpacity(.65), borderRadius: BorderRadius.circular(15), border: Border.all(color: AppColors.lavenderStrong)),
      child: TextField(
        minLines: maxLines,
        maxLines: maxLines,
        decoration: InputDecoration(
          prefixIcon: icon == null ? null : Icon(icon, size: 18, color: AppColors.muted),
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        ),
      ),
    );
  }
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.currentIndex});
  final int currentIndex;

  static const routes = [Routes.dashboard, Routes.chat, Routes.programs, Routes.review, Routes.profile];
  static const labels = ['Home', 'Chat', 'Programs', 'Review', 'Profile'];
  static const icons = [Icons.home_outlined, Icons.chat_bubble_outline, Icons.menu_book_outlined, Icons.star_border_rounded, Icons.person_outline_rounded];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(.98),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(labels.length, (i) {
          final active = i == currentIndex;
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              if (ModalRoute.of(context)?.settings.name != routes[i]) {
                Navigator.pushReplacementNamed(context, routes[i]);
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(color: active ? AppColors.lavender : Colors.transparent, borderRadius: BorderRadius.circular(18)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icons[i], size: 20, color: active ? AppColors.plum : AppColors.muted),
                  const SizedBox(height: 3),
                  Text(labels[i], style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: active ? AppColors.plum : AppColors.muted)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

Widget sectionLabel(String text) => Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Text(text.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: AppColors.muted, letterSpacing: 1.2)),
    );

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF48145F), Color(0xFF8736B0)]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(color: Colors.white.withOpacity(.14), borderRadius: BorderRadius.circular(26), border: Border.all(color: Colors.white.withOpacity(.18))),
                  child: const Icon(Icons.favorite_border_rounded, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 44),
                const Text('Reconnect', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 8),
                Text('with Georgia Sterling', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white.withOpacity(.82))),
                const SizedBox(height: 14),
                Text('Let’s work through this together.', style: TextStyle(fontSize: 15, color: Colors.white.withOpacity(.72), fontWeight: FontWeight.w600)),
                const Spacer(),
                PrimaryButton(label: 'Sign In', onTap: () => Navigator.pushNamed(context, Routes.login)),
                const SizedBox(height: 12),
                SecondaryButton(label: 'Create Account', onTap: () => Navigator.pushNamed(context, Routes.createAccount)),
                const SizedBox(height: 46),
                Text('By continuing, you agree to our Terms of Service and Privacy Policy.', textAlign: TextAlign.center, style: TextStyle(fontSize: 10.5, color: Colors.white.withOpacity(.56), height: 1.4)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return AuthFormPage(
      icon: Icons.favorite_border_rounded,
      title: 'Welcome back',
      subtitle: 'Sign in to continue your journey.',
      children: [
        const AppInput(hint: 'you@email.com', icon: Icons.mail_outline_rounded),
        const AppInput(hint: 'Enter your password', icon: Icons.lock_outline_rounded),
        Align(alignment: Alignment.centerLeft, child: TextButton(onPressed: () => Navigator.pushNamed(context, Routes.forgotPassword), child: const Text('Forgot password?'))),
        PrimaryButton(label: 'Sign In', onTap: () => Navigator.pushReplacementNamed(context, Routes.dashboard)),
        const SizedBox(height: 16),
        Row(children: [Expanded(child: Divider(color: AppColors.lavenderStrong)), Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('or continue with', style: small)), Expanded(child: Divider(color: AppColors.lavenderStrong))]),
        const SizedBox(height: 14),
        Row(children: [Expanded(child: SecondaryButton(label: 'Apple')), const SizedBox(width: 10), Expanded(child: SecondaryButton(label: 'Google'))]),
        const SizedBox(height: 16),
        Center(child: TextButton(onPressed: () => Navigator.pushNamed(context, Routes.createAccount), child: const Text('Don’t have an account? Sign up'))),
      ],
    );
  }
}

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});
  @override
  Widget build(BuildContext context) {
    return AuthFormPage(
      icon: Icons.auto_awesome_rounded,
      title: 'Create account',
      subtitle: 'Begin your journey toward clarity.',
      children: [
        Row(children: [Expanded(child: AppInput(hint: 'First', icon: Icons.person_outline)), const SizedBox(width: 8), Expanded(child: AppInput(hint: 'Last'))]),
        const AppInput(hint: 'you@email.com', icon: Icons.mail_outline_rounded),
        const AppInput(hint: 'Create a password', icon: Icons.lock_outline_rounded),
        Text('Use 8+ characters with letters and numbers.', style: small),
        const SizedBox(height: 10),
        Row(children: [Checkbox(value: true, onChanged: (_) {}), Expanded(child: Text('I agree to the Terms of Service and Privacy Policy.', style: small))]),
        const SizedBox(height: 8),
        PrimaryButton(label: 'Create Account', onTap: () => Navigator.pushReplacementNamed(context, Routes.dashboard)),
        Center(child: TextButton(onPressed: () => Navigator.pushNamed(context, Routes.login), child: const Text('Already have an account? Sign in'))),
      ],
    );
  }
}

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});
  @override
  Widget build(BuildContext context) {
    return AuthFormPage(
      icon: Icons.mail_outline_rounded,
      title: 'Forgot password?',
      subtitle: 'No worries. Enter your email and we’ll send you a reset link.',
      children: [
        const AppInput(hint: 'you@email.com', icon: Icons.mail_outline_rounded),
        PrimaryButton(label: 'Send Reset Link', onTap: () => Navigator.pushNamed(context, Routes.login)),
      ],
    );
  }
}

class AuthFormPage extends StatelessWidget {
  const AuthFormPage({super.key, required this.icon, required this.title, required this.subtitle, required this.children});
  final IconData icon;
  final String title;
  final String subtitle;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    return AppShell(
      showBack: true,
      padding: const EdgeInsets.fromLTRB(24, 50, 24, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SoftIcon(icon),
          const SizedBox(height: 38),
          Text(title, style: h1),
          const SizedBox(height: 8),
          Text(subtitle, style: body),
          const SizedBox(height: 28),
          ...children,
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    return AppShell(
      bottomIndex: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [const SoftIcon(Icons.favorite_border_rounded, size: 18), const SizedBox(width: 8), Text('Reconnect', style: small), const Spacer(), const SoftIcon(Icons.notifications_none_rounded, size: 18)]),
          const SizedBox(height: 10),
          Text('Hi, welcome back', style: h1),
          Text('Let’s work through this together.', style: body),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), gradient: const LinearGradient(colors: [AppColors.plum, AppColors.plum2]), boxShadow: [BoxShadow(color: AppColors.plum.withOpacity(.28), blurRadius: 28, offset: Offset(0, 14))]),
            child: Row(
              children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    SoftIcon(Icons.auto_awesome_rounded, bg: Colors.white.withOpacity(.12), color: Colors.white),
                    const SizedBox(height: 16),
                    const Text('Talk with Georgia’s AI Guide', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900, height: 1.1)),
                    const SizedBox(height: 8),
                    Text('A calm, private space to slow down, name what’s true, and find your next step.', style: TextStyle(color: Colors.white.withOpacity(.82), fontSize: 13, height: 1.4)),
                    const SizedBox(height: 12),
                    Row(children: [Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle)), const SizedBox(width: 8), Text('Available now', style: TextStyle(color: Colors.white.withOpacity(.9), fontWeight: FontWeight.w700, fontSize: 12))]),
                  ]),
                ),
                IconButton(onPressed: () => Navigator.pushNamed(context, Routes.chat), icon: const Icon(Icons.chevron_right_rounded, color: Colors.white, size: 34)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.08,
            children: [
              ActionTile(icon: Icons.star_border_rounded, title: 'Georgia Review', subtitle: 'One-time analysis', onTap: () => Navigator.pushNamed(context, Routes.review)),
              ActionTile(icon: Icons.menu_book_outlined, title: 'Guided Programs', subtitle: 'Step-by-step healing', onTap: () => Navigator.pushNamed(context, Routes.programs)),
              ActionTile(icon: Icons.lightbulb_outline_rounded, title: 'Georgia’s Insight', subtitle: 'Wisdom & guidance', onTap: () => Navigator.pushNamed(context, Routes.insights)),
              ActionTile(icon: Icons.bookmark_border_rounded, title: 'Saved Reflections', subtitle: 'Your private notes', onTap: () => Navigator.pushNamed(context, Routes.savedReflections)),
            ],
          ),
          const SizedBox(height: 16),
          PremiumCard(child: Text('“The quality of your relationships determines the quality of your life.”\n— Georgia Sterling', style: body.copyWith(color: AppColors.plum, fontStyle: FontStyle.italic))),
        ],
      ),
    );
  }
}

class ActionTile extends StatelessWidget {
  const ActionTile({super.key, required this.icon, required this.title, required this.subtitle, this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return PremiumCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SoftIcon(icon, bg: AppColors.champagne, size: 18),
        const Spacer(),
        Text(title, style: const TextStyle(fontSize: 14, color: AppColors.ink, fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text(subtitle, style: small),
      ]),
    );
  }
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) {
    return AppShell(
      bottomIndex: 1,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [const SoftIcon(Icons.auto_awesome_rounded), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Georgia’s AI Guide', style: h2), Text('A quiet, private room for clarity.', style: body)])), const Badge('Online', color: Color(0xFFE8FAF1), textColor: AppColors.green)]),
        const SizedBox(height: 12),
        SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: const [ChipPill('I want them back'), ChipPill('I feel confused'), ChipPill('We’re not talking'), ChipPill('I need clarity')])),
        const SizedBox(height: 72),
        Center(child: SoftIcon(Icons.favorite_border_rounded, bg: AppColors.lavender, color: AppColors.plum2, size: 28)),
        const SizedBox(height: 28),
        Center(child: Text('Start with what feels heaviest.', style: h2.copyWith(fontSize: 18), textAlign: TextAlign.center)),
        const SizedBox(height: 8),
        Center(child: Text('Share what happened, what you’re feeling, or what you’re unsure about.', style: body, textAlign: TextAlign.center)),
        const SizedBox(height: 22),
        Row(children: [Expanded(child: SupportCard(icon: Icons.self_improvement_rounded, title: 'Grounding Exercise', subtitle: '3 min · Calm now')), const SizedBox(width: 12), Expanded(child: SupportCard(icon: Icons.menu_book_outlined, title: 'Daily Reflection', subtitle: '5 min · Find clarity'))]),
        const SizedBox(height: 100),
        Row(children: [Expanded(child: AppInput(hint: 'Share what’s on your mind…')), const SizedBox(width: 8), const SoftIcon(Icons.send_rounded)]),
      ]),
    );
  }
}

class SupportCard extends StatelessWidget {
  const SupportCard({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => PremiumCard(margin: EdgeInsets.zero, padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [SoftIcon(icon, size: 16), const SizedBox(height: 14), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900)), Text(subtitle, style: small)]));
}

class ConversationHistoryPage extends StatelessWidget {
  const ConversationHistoryPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text('Conversation History', style: h1), Text('Return to previous conversations when you need context.', style: body), const SizedBox(height: 20),
    HistoryCard(title: 'Trying to understand the silence', preview: 'I’m not sure if reaching out will help or make things worse.', meta: '8 messages', date: 'Today'),
    HistoryCard(title: 'No contact clarity', preview: 'I need help knowing whether silence is helping or hurting.', meta: '5 messages', date: 'Yesterday'),
    PremiumCard(color: AppColors.lavender, child: Text('Your conversations with Georgia’s AI Guide are private and saved only for your reference.', style: body, textAlign: TextAlign.center)),
  ]));
}

class HistoryCard extends StatelessWidget {
  const HistoryCard({super.key, required this.title, required this.preview, required this.meta, required this.date});
  final String title, preview, meta, date;
  @override
  Widget build(BuildContext context) => PremiumCard(child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900))), Text(date, style: small)]), const SizedBox(height: 6), Text(preview, style: body), const SizedBox(height: 10), Row(children: [const Icon(Icons.chat_bubble_outline_rounded, size: 14, color: AppColors.muted), const SizedBox(width: 6), Text(meta, style: small)])])), const Icon(Icons.chevron_right_rounded, color: AppColors.muted)]));
}

class ReviewSelectionPage extends StatelessWidget {
  const ReviewSelectionPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(bottomIndex: 3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Badge('Georgia Review'), const SizedBox(height: 12), Text('Personalized for you', style: h1), Text('Send your situation for deeper, personalized relationship analysis from Georgia’s method.', style: body), const SizedBox(height: 14),
    NoticeCard(text: 'These are one-time purchases, not monthly subscriptions.'),
    ReviewPackageCard(name: 'Basic Review', price: '\$19.99', label: 'one-time', bodyText: 'A focused read on your current situation and what to do next.', bullets: ['Written relationship analysis', '3 core insights', '48h delivery'], button: 'Select Basic Review', onTap: () => Navigator.pushNamed(context, Routes.submission1)),
    ReviewPackageCard(name: 'Premium Review', price: '\$39.99', label: 'one-time', badge: 'Most Popular', highlighted: true, bodyText: 'A deeper exploration of your dynamic with personalized coaching and pattern mapping.', bullets: ['Everything in Basic', 'Deeper emotional pattern analysis', 'Clear next-step guidance', 'Priority review'], button: 'Select Premium Review', onTap: () => Navigator.pushNamed(context, Routes.submission1)),
    ReviewPackageCard(name: 'Deep Review', price: '\$89.99', label: 'one-time', badge: 'Most Complete', bodyText: 'For complex situations, long histories, marriage crisis, or reconnection strategy.', bullets: ['Everything in Premium', 'Full relationship timeline review', 'Personalized reconnection strategy', 'Most complete guidance available'], button: 'Select Deep Review', onTap: () => Navigator.pushNamed(context, Routes.submission1)),
  ]));
}

class ReviewDeepPage extends StatelessWidget {
  const ReviewDeepPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Deep Review', style: h1), Text('Most Complete', style: body), const SizedBox(height: 18), ReviewPackageCard(name: 'Deep Review', price: '\$89.99', label: 'one-time', badge: 'Most Complete', bodyText: 'For complex situations, long histories, marriage crisis, or reconnection strategy.', bullets: ['Everything in Premium', 'Full relationship timeline review', 'Personalized reconnection strategy', 'Most complete guidance available'], button: 'Select Deep Review', onTap: () => Navigator.pushNamed(context, Routes.submission1)), NoticeCard(text: 'These are one-time purchases, not monthly subscriptions.') ]));
}

class ReviewPackageCard extends StatelessWidget {
  const ReviewPackageCard({super.key, required this.name, required this.price, required this.label, required this.bodyText, required this.bullets, required this.button, this.onTap, this.badge, this.highlighted = false});
  final String name, price, label, bodyText, button;
  final List<String> bullets;
  final String? badge;
  final bool highlighted;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final textColor = highlighted ? Colors.white : AppColors.ink;
    return PremiumCard(
      color: highlighted ? AppColors.plum : AppColors.surface,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Text(name, style: TextStyle(fontWeight: FontWeight.w900, color: textColor)), const Spacer(), if (badge != null) Badge(badge!, color: highlighted ? Colors.white24 : AppColors.lavender, textColor: highlighted ? Colors.white : AppColors.plum)]),
        const SizedBox(height: 10), Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(price, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: textColor)), const SizedBox(width: 8), Text(label, style: TextStyle(color: highlighted ? Colors.white70 : AppColors.muted, fontWeight: FontWeight.w700))]),
        const SizedBox(height: 8), Text(bodyText, style: body.copyWith(color: highlighted ? Colors.white70 : AppColors.muted)),
        const SizedBox(height: 12), ...bullets.map((b) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(children: [Icon(Icons.check_circle_outline_rounded, size: 15, color: highlighted ? Colors.white : AppColors.plum2), const SizedBox(width: 8), Expanded(child: Text(b, style: body.copyWith(fontSize: 12.5, color: highlighted ? Colors.white : AppColors.ink)))]))),
        const SizedBox(height: 10), PrimaryButton(label: button, onTap: onTap),
      ]),
    );
  }
}

class NoticeCard extends StatelessWidget {
  const NoticeCard({super.key, required this.text, this.danger = false});
  final String text;
  final bool danger;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: danger ? const Color(0xFFFFEDF0) : AppColors.champagne, borderRadius: BorderRadius.circular(16), border: Border.all(color: danger ? const Color(0xFFFFCCD4) : const Color(0xFFFFE0A8))),
    child: Row(children: [Icon(danger ? Icons.warning_amber_rounded : Icons.info_outline_rounded, color: danger ? AppColors.danger : const Color(0xFFAD781B), size: 18), const SizedBox(width: 10), Expanded(child: Text(text, style: TextStyle(color: danger ? AppColors.danger : const Color(0xFF8C6722), fontWeight: FontWeight.w700, fontSize: 12, height: 1.35)))]),
  );
}

class ReviewSubmissionStep1Page extends StatelessWidget {
  const ReviewSubmissionStep1Page({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [ProgressHeader(step: 1), const SoftIcon(Icons.edit_outlined), const SizedBox(height: 32), Text('What is your relationship status?', style: h2), Text('This helps Georgia understand where things currently stand.', style: body), const SizedBox(height: 20), Wrap(children: const [ChipPill('Dating'), ChipPill('Married'), ChipPill('Separated'), ChipPill('Broken up'), ChipPill('No contact'), ChipPill('It’s complicated')]), const SizedBox(height: 180), PrimaryButton(label: 'Continue', onTap: () => Navigator.pushNamed(context, Routes.submission2)), Center(child: Padding(padding: const EdgeInsets.only(top: 12), child: Text('Your submission is private and confidential.', style: small))) ]));
}

class ReviewSubmissionStep2Page extends StatelessWidget {
  const ReviewSubmissionStep2Page({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [ProgressHeader(step: 2), const SoftIcon(Icons.edit_outlined), const SizedBox(height: 28), Text('Tell Georgia what happened', style: h2), Text('Be honest, specific, and clear. The more context you share, the better your review can be.', style: body), const SizedBox(height: 18), Text('WHAT HAPPENED?', style: small), const AppInput(hint: 'Describe the relationship and what changed…'), Text('WHAT IS YOUR CURRENT SITUATION?', style: small), const AppInput(hint: 'Where do things stand today?'), Text('WHAT OUTCOME DO YOU WANT?', style: small), const AppInput(hint: 'Clarity, reconnection, closure, strategy…'), const SizedBox(height: 60), PrimaryButton(label: 'Continue', onTap: () => Navigator.pushNamed(context, Routes.submission3)), Center(child: Padding(padding: const EdgeInsets.only(top: 12), child: Text('Your submission is private and confidential.', style: small))) ]));
}

class ReviewSubmissionStep3Page extends StatelessWidget {
  const ReviewSubmissionStep3Page({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [ProgressHeader(step: 3), const SoftIcon(Icons.edit_outlined), const SizedBox(height: 28), Text('Add context', style: h2), const SizedBox(height: 16), Text('WHAT HAVE YOU ALREADY TRIED?', style: small), Wrap(children: const [ChipPill('No contact', selected: true), ChipPill('Apologized', selected: true), ChipPill('Sent messages'), ChipPill('Asked for another chance'), ChipPill('Therapy'), ChipPill('Nothing yet'), ChipPill('Other')]), const SizedBox(height: 10), PremiumCard(color: AppColors.lavender, child: Row(children: [const SoftIcon(Icons.upload_file_rounded), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Upload screenshots', style: h2.copyWith(fontSize: 15)), Text('Add screenshots, messages, or context. Limit: up to 5 screenshots.', style: body)]))])), NoticeCard(text: 'Please do not upload illegal, explicit, or unsafe content. Your submission should focus on relationship context and communication.'), const SizedBox(height: 44), PrimaryButton(label: 'Submit to Georgia', onTap: () => Navigator.pushNamed(context, Routes.reviewConfirmation)), Center(child: Padding(padding: const EdgeInsets.only(top: 12), child: Text('Your submission is private and confidential.', style: small))) ]));
}

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key, required this.step});
  final int step;
  @override
  Widget build(BuildContext context) => Row(children: [Text('Step $step of 3', style: small), const SizedBox(width: 12), Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(99), child: LinearProgressIndicator(value: step / 3, minHeight: 4, backgroundColor: AppColors.lavender, valueColor: const AlwaysStoppedAnimation(AppColors.plum2))))]);
}

class ReviewConfirmationPage extends StatelessWidget {
  const ReviewConfirmationPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [const SizedBox(height: 64), const SoftIcon(Icons.check_circle_outline_rounded, bg: AppColors.lavender, size: 36), const SizedBox(height: 28), const Badge('RECEIVED'), const SizedBox(height: 12), Text('Georgia’s on it.', style: h1, textAlign: TextAlign.center), const SizedBox(height: 10), Text('Your review has been submitted. Georgia Review is designed for deeper, thoughtful guidance based on your situation and the context you provided.', style: body, textAlign: TextAlign.center), const SizedBox(height: 28), PremiumCard(child: Column(children: const [InfoLine(icon: Icons.schedule_rounded, label: 'Expected delivery', value: 'Within 24–48 hours'), InfoLine(icon: Icons.mail_outline_rounded, label: 'Sent to', value: 'member@email.com'), InfoLine(icon: Icons.lock_outline_rounded, label: 'Privacy', value: '100% confidential')])), PrimaryButton(label: 'Back to Home', onTap: () => Navigator.pushNamedAndRemoveUntil(context, Routes.dashboard, (_) => false)), const SizedBox(height: 12), SecondaryButton(label: 'View Review History', onTap: () => Navigator.pushNamed(context, Routes.reviewHistory)) ]));
}

class InfoLine extends StatelessWidget {
  const InfoLine({super.key, required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label, value;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 12), child: Row(children: [SoftIcon(icon, size: 17), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: small), Text(value, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink))]))]));
}

class ReviewHistoryPage extends StatelessWidget {
  const ReviewHistoryPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Review History', style: h1), Text('Track your submitted Georgia Reviews.', style: body), const SizedBox(height: 18), ReviewHistoryCard(title: 'Premium Review', status: 'Received', date: 'Today', outcome: 'Clarity and next steps', onTap: () => Navigator.pushNamed(context, Routes.reviewDetail)), ReviewHistoryCard(title: 'Basic Review', status: 'Completed', date: 'Jun 12', outcome: 'Understanding what went wrong', onTap: () => Navigator.pushNamed(context, Routes.reviewDone))]));
}

class ReviewHistoryCard extends StatelessWidget {
  const ReviewHistoryCard({super.key, required this.title, required this.status, required this.date, required this.outcome, this.onTap});
  final String title, status, date, outcome;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => PremiumCard(onTap: onTap, child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w900)), const SizedBox(width: 8), Badge(status, color: status == 'Completed' ? const Color(0xFFE7F9EF) : AppColors.champagne, textColor: status == 'Completed' ? AppColors.green : const Color(0xFFB88726)), const Spacer(), Text(date, style: small)]), const SizedBox(height: 12), Text('Desired outcome: $outcome', style: body)])), const Icon(Icons.chevron_right_rounded, color: AppColors.muted)]));
}

class ReviewDetailPage extends StatelessWidget { const ReviewDetailPage({super.key}); @override Widget build(BuildContext context) => ReviewDetailBase(completed: false); }
class ReviewDonePage extends StatelessWidget { const ReviewDonePage({super.key}); @override Widget build(BuildContext context) => ReviewDetailBase(completed: true); }

class ReviewDetailBase extends StatelessWidget {
  const ReviewDetailBase({super.key, required this.completed});
  final bool completed;
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text('Review Details', style: h1), const SizedBox(height: 16), PremiumCard(child: Column(children: [InfoRow(label: 'Status', value: completed ? 'Completed' : 'Received', trailing: Badge(completed ? 'Completed' : 'Received', color: completed ? const Color(0xFFE7F9EF) : AppColors.champagne, textColor: completed ? AppColors.green : const Color(0xFFB88726))), const Divider(), const InfoRow(label: 'Review Type', value: 'Premium Review'), const Divider(), const InfoRow(label: 'Submitted', value: 'Today, 9:41AM'), const Divider(), const InfoRow(label: 'Relationship status', value: 'It’s complicated'), const Divider(), const InfoRow(label: 'Desired outcome', value: 'Clarity and next steps')])),
    sectionLabel('Your Story'), PremiumCard(child: Text('We’ve been together for two and a half years. Things were good until about six months ago when she became more distant. We tried to work through it but after a difficult conversation she said she needed space.', style: body.copyWith(color: AppColors.ink))),
    sectionLabel('Georgia’s Response'), if (!completed) PremiumCard(color: AppColors.lavender, child: Row(children: [const SoftIcon(Icons.schedule_rounded), const SizedBox(width: 12), Text('Awaiting review', style: h2.copyWith(fontSize: 16))])) else PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.plum, borderRadius: BorderRadius.circular(18)), child: Row(children: [const SoftIcon(Icons.auto_awesome_rounded, bg: Colors.white24, color: Colors.white), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Georgia’s guidance', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)), Text('Premium Review · Completed', style: TextStyle(color: Colors.white70, fontSize: 12))]))])), const SizedBox(height: 16), Text('Your situation shows a pattern of pressure, silence, and uncertainty. The safest next step is to slow down, stop seeking immediate reassurance, and create one calm point of communication when the timing is right.', style: body.copyWith(color: AppColors.ink)), const SizedBox(height: 16), NoticeCard(text: 'Recommended next step: Do not send another emotional message today. Write what you want to say privately first, then return to it when your nervous system is calmer.')]))
  ]));
}

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, required this.value, this.trailing});
  final String label, value;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: small), const SizedBox(height: 4), Text(value, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink))])), if (trailing != null) trailing!]));
}

class Program {
  const Program({required this.title, required this.subtitle, required this.day, required this.focus, required this.total, required this.modules, required this.reflection, required this.route});
  final String title, subtitle, day, focus, total, reflection, route;
  final List<String> modules;
}

class ProgramData {
  static const thirty = Program(title: '30 Days to Reconnect', subtitle: 'A guided path to rebuild emotional safety and connection.', day: 'Day 7 of 30 · Week 1', focus: 'Rebuild emotional safety before asking for closeness.', total: '6 of 30 sessions complete', modules: ['Stabilize before you speak', 'Understand the emotional distance', 'Stop pressure-based communication', 'Rebuild safety', 'Clarify your intention'], reflection: 'What would change if you stopped trying to force the outcome and focused on becoming safe to talk to?', route: Routes.program30);
  static const breakup = Program(title: 'Recovery After Breakup', subtitle: 'Regain stability, clarity, and self-control after separation.', day: 'Day 1 of 21 · Week 1', focus: 'Stabilize your emotions before deciding your next move.', total: '0 of 21 sessions complete', modules: ['Stop emotional spiraling', 'Understand what actually happened', 'Avoid desperate contact', 'Rebuild your center', 'Choose your next move wisely'], reflection: 'What are you tempted to do today that may come from fear instead of clarity?', route: Routes.programBreakup);
  static const marriage = Program(title: 'Marriage Reset', subtitle: 'For emotional distance, silence, resentment, and disconnection.', day: 'Day 1 of 28 · Week 1', focus: 'Rebuild emotional safety before addressing the deeper patterns.', total: '0 of 28 sessions complete', modules: ['Rebuild emotional safety', 'Reduce defensiveness', 'Reopen communication', 'Restore affection without pressure', 'Create a healthier next chapter'], reflection: 'What would make your partner feel emotionally safer with you this week?', route: Routes.programMarriage);
  static const noContact = Program(title: 'No Contact Clarity', subtitle: 'Use silence with maturity, not fear.', day: 'Day 1 of 14 · Week 1', focus: 'Understand when silence serves healing and when it serves fear.', total: '0 of 14 sessions complete', modules: ['When no contact helps', 'When no contact becomes avoidance', 'What not to send', 'How to regain emotional control', 'When to reopen communication'], reflection: 'Are you using silence to heal, or to secretly wait for a reaction?', route: Routes.programNoContact);
  static const selfWorth = Program(title: 'Self-Worth Rebuild', subtitle: 'Recover your confidence after rejection, distance, or emotional loss.', day: 'Day 1 of 21 · Week 1', focus: 'Separate your worth from their response.', total: '0 of 21 sessions complete', modules: ['Separate your worth from their response', 'Rebuild identity', 'Stop chasing validation', 'Create emotional strength', 'Prepare for healthier love'], reflection: 'Who are you becoming outside of this relationship?', route: Routes.programSelfWorth);
}

class ProgramsPage extends StatelessWidget {
  const ProgramsPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(bottomIndex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Guided Programs', style: h1), Text('Curated paths designed by Georgia for real healing.', style: body), const SizedBox(height: 12), SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: const [ChipPill('For You', selected: true), ChipPill('Healing'), ChipPill('Communication'), ChipPill('Clarity')])), sectionLabel('Continue'), ProgramCard(data: ProgramData.thirty, compact: true), sectionLabel('All Programs'), ProgramCard(data: ProgramData.thirty), ProgramCard(data: ProgramData.breakup), ProgramCard(data: ProgramData.marriage), ProgramCard(data: ProgramData.noContact), ProgramCard(data: ProgramData.selfWorth)]));
}

class ProgramsContinuedPage extends StatelessWidget {
  const ProgramsContinuedPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Guided Programs', style: h1), Text('More programs', style: body), sectionLabel('All Programs'), ProgramCard(data: ProgramData.noContact), ProgramCard(data: ProgramData.selfWorth), PremiumCard(color: AppColors.lavender, child: Text('New programs are added regularly based on Georgia’s guidance method.', style: body, textAlign: TextAlign.center))]));
}

class ProgramCard extends StatelessWidget {
  const ProgramCard({super.key, required this.data, this.compact = false});
  final Program data;
  final bool compact;
  @override
  Widget build(BuildContext context) => PremiumCard(onTap: () => Navigator.pushNamed(context, data.route), child: Row(children: [SoftIcon(Icons.menu_book_outlined, bg: AppColors.lavender), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(data.title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)), const SizedBox(height: 4), Text(compact ? 'Session 7 of 30 · Week 2' : data.subtitle, style: body), const SizedBox(height: 8), Text(compact ? '6 of 30 sessions complete' : data.total, style: small)])), const SizedBox(width: 8), PrimaryMiniButton(label: compact ? 'Continue' : 'Start') ]));
}

class PrimaryMiniButton extends StatelessWidget {
  const PrimaryMiniButton({super.key, required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9), decoration: BoxDecoration(color: AppColors.plum, borderRadius: BorderRadius.circular(12)), child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 11)));
}

class ProgramDetailPage extends StatelessWidget {
  const ProgramDetailPage({super.key, required this.data});
  final Program data;
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(data.title, style: h1), Text(data.subtitle, style: body), const SizedBox(height: 20), Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppColors.plum2, borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [AppColors.plum, AppColors.plum2])), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const SoftIcon(Icons.menu_book_outlined, bg: Colors.white24, color: Colors.white), const SizedBox(height: 12), Text(data.day, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)), const SizedBox(height: 8), Text('Focus: ${data.focus}', style: TextStyle(color: Colors.white.withOpacity(.88), fontWeight: FontWeight.w700, height: 1.35)), const SizedBox(height: 14), ClipRRect(borderRadius: BorderRadius.circular(99), child: LinearProgressIndicator(value: data.title.contains('30') ? .20 : .05, minHeight: 5, backgroundColor: Colors.white24, valueColor: const AlwaysStoppedAnimation(Colors.white60))), const SizedBox(height: 8), Text(data.total, style: TextStyle(color: Colors.white.withOpacity(.75), fontSize: 11))])), sectionLabel('Program Modules'), PremiumCard(padding: EdgeInsets.zero, child: Column(children: data.modules.map((m) => ModuleRow(m)).toList())), sectionLabel('Daily Reflection'), PremiumCard(color: AppColors.lavender, child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const SoftIcon(Icons.auto_awesome_rounded, size: 16), const SizedBox(width: 10), Expanded(child: Text(data.reflection, style: body.copyWith(color: AppColors.plum, fontStyle: FontStyle.italic)))])), PrimaryButton(label: data.title.contains('30') ? 'Continue Program' : 'Start Program') ]));
}

class ModuleRow extends StatelessWidget {
  const ModuleRow(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13), decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.lavender.withOpacity(.85)))), child: Row(children: [const Icon(Icons.circle, size: 10, color: AppColors.lavenderStrong), const SizedBox(width: 10), Expanded(child: Text(title, style: body.copyWith(color: AppColors.ink))), const Badge('NEXT') ]));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(bottomIndex: 4, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Profile', style: h1), const SizedBox(height: 14), ProfileHeader(), PlanUpgradeCard(), sectionLabel('Account'), MenuGroup(rows: [MenuItemData('Personal Information', Icons.person_outline_rounded, Routes.personalInfo), MenuItemData('Manage Plan', Icons.workspace_premium_outlined, Routes.subscription), MenuItemData('Review History', Icons.star_border_rounded, Routes.reviewHistory), MenuItemData('Conversation History', Icons.forum_outlined, Routes.conversationHistory)]), sectionLabel('Content'), MenuGroup(rows: [MenuItemData('Saved Reflections', Icons.bookmark_border_rounded, Routes.savedReflections), MenuItemData('Georgia’s Insights', Icons.lightbulb_outline_rounded, Routes.insights), MenuItemData('Notifications', Icons.notifications_none_rounded, Routes.notifications)]), sectionLabel('Support & Legal'), MenuGroup(rows: [MenuItemData('Privacy & Security', Icons.lock_outline_rounded, Routes.privacySecurity), MenuItemData('Help Center', Icons.help_outline_rounded, Routes.help), MenuItemData('About', Icons.info_outline_rounded, Routes.about), MenuItemData('Delete Account Request', Icons.delete_outline_rounded, Routes.deleteAccount, danger: true), MenuItemData('Log Out', Icons.logout_rounded, Routes.welcome)]) ]));
}

class ProfileContinuedPage extends StatelessWidget {
  const ProfileContinuedPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, title: 'Profile', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [sectionLabel('Content'), MenuGroup(rows: [MenuItemData('Saved Reflections', Icons.bookmark_border_rounded, Routes.savedReflections), MenuItemData('Georgia’s Insights', Icons.lightbulb_outline_rounded, Routes.insights), MenuItemData('Notifications', Icons.notifications_none_rounded, Routes.notifications)]), sectionLabel('Support & Legal'), MenuGroup(rows: [MenuItemData('Privacy & Security', Icons.lock_outline_rounded, Routes.privacySecurity), MenuItemData('Help Center', Icons.help_outline_rounded, Routes.help), MenuItemData('About', Icons.info_outline_rounded, Routes.about), MenuItemData('Delete Account Request', Icons.delete_outline_rounded, Routes.deleteAccount, danger: true), MenuItemData('Log Out', Icons.logout_rounded, Routes.welcome)]), Center(child: Text('Reconnect with Georgia Sterling · member@email.com', style: small))]));
}

class ProfileHeader extends StatelessWidget { const ProfileHeader({super.key}); @override Widget build(BuildContext context) => PremiumCard(child: Row(children: [Container(width: 54, height: 54, decoration: BoxDecoration(color: AppColors.plum2, borderRadius: BorderRadius.circular(18)), child: const Center(child: Text('G', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)))), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Georgia Member', style: h2.copyWith(fontSize: 16)), Text('member@email.com', style: body)])), const Badge('Edit') ])); }
class PlanUpgradeCard extends StatelessWidget { const PlanUpgradeCard({super.key}); @override Widget build(BuildContext context) => PremiumCard(color: AppColors.lavender, child: Row(children: [const SoftIcon(Icons.workspace_premium_outlined), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Free Plan', style: h2.copyWith(fontSize: 16)), Text('Upgrade for full access', style: body)])), PrimaryMiniButton(label: 'Upgrade') ])); }
class MenuItemData { const MenuItemData(this.label, this.icon, this.route, {this.danger = false}); final String label; final IconData icon; final String route; final bool danger; }
class MenuGroup extends StatelessWidget { const MenuGroup({super.key, required this.rows}); final List<MenuItemData> rows; @override Widget build(BuildContext context) => PremiumCard(padding: EdgeInsets.zero, child: Column(children: rows.map((r) => MenuRow(item: r)).toList())); }
class MenuRow extends StatelessWidget { const MenuRow({super.key, required this.item}); final MenuItemData item; @override Widget build(BuildContext context) => InkWell(onTap: () => Navigator.pushNamed(context, item.route), child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15), decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.lavender.withOpacity(.7)))), child: Row(children: [SoftIcon(item.icon, size: 17, bg: item.danger ? const Color(0xFFFFE7EA) : AppColors.lavender, color: item.danger ? AppColors.danger : AppColors.muted), const SizedBox(width: 12), Expanded(child: Text(item.label, style: TextStyle(fontWeight: FontWeight.w800, color: item.danger ? AppColors.danger : AppColors.ink))), const Icon(Icons.chevron_right_rounded, color: AppColors.muted)]))); }

class PersonalInfoPage extends StatelessWidget {
  const PersonalInfoPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Personal Information', style: h1), const SizedBox(height: 18), PremiumCard(child: Column(children: const [InfoRow(label: 'Full Name', value: 'Georgia Member'), Divider(), InfoRow(label: 'Email', value: 'member@email.com'), Divider(), InfoRow(label: 'Account Status', value: 'Active'), Divider(), InfoRow(label: 'Current Plan', value: 'Free Plan'), Divider(), InfoRow(label: 'Member Since', value: 'June 2026')])), PrimaryButton(label: 'Edit Information'), const SizedBox(height: 12), Center(child: Text('Contact support if you need to change your email address or account details.', style: small, textAlign: TextAlign.center))]));
}

class SubscriptionPage extends StatelessWidget {
  const SubscriptionPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Choose a Plan', style: h1), Text('Upgrade anytime. Cancel anytime.', style: body), const SizedBox(height: 16), Row(mainAxisAlignment: MainAxisAlignment.center, children: const [ChipPill('Monthly', selected: true), ChipPill('Annual'), Badge('-20%', color: Color(0xFFE6FFF1), textColor: AppColors.green)]), const SizedBox(height: 12), PlanCard(name: 'Free', price: '\$0', label: '/month', bullets: ['Limited access to Georgia’s AI Guide', 'Basic dashboard access', 'Limited program preview', 'Georgia Review purchase access']), PlanCard(name: 'Plus', price: '\$19.99', label: '/month', bullets: ['Expanded conversations with Georgia’s AI Guide', 'Guided programs', 'Saved reflections', 'Conversation history', 'Weekly insights']), PlanCard(name: 'Premium', price: '\$49.99', label: '/month', badge: 'Most Popular', highlighted: true, bullets: ['Everything in Plus', 'Full journey memory', 'Deeper emotional guidance tools', 'Priority program access', 'Community access']), PlanCard(name: 'Deep', price: '\$99.99', label: '/month', badge: 'Most Complete', bullets: ['Everything in Premium', 'Advanced relationship strategy tools', 'Premium community access', 'Highest level app experience'])]));
}

class SubscriptionDeepPage extends StatelessWidget {
  const SubscriptionDeepPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Subscription Plans', style: h1), Text('Premium & Deep Plans', style: body), const SizedBox(height: 16), PlanCard(name: 'Premium', price: '\$49.99', label: '/month', badge: 'Most Popular', highlighted: true, bullets: ['Everything in Plus', 'Full journey memory', 'Deeper emotional guidance tools', 'Priority program access', 'Community access']), PlanCard(name: 'Deep', price: '\$99.99', label: '/month', badge: 'Most Complete', bullets: ['Everything in Premium', 'Advanced relationship strategy tools', 'Premium community access', 'Highest level app experience']), Center(child: Text('Billed monthly. Cancel anytime. No hidden fees.', style: small))]));
}

class PlanCard extends StatelessWidget {
  const PlanCard({super.key, required this.name, required this.price, required this.label, required this.bullets, this.badge, this.highlighted = false});
  final String name, price, label;
  final List<String> bullets;
  final String? badge;
  final bool highlighted;
  @override
  Widget build(BuildContext context) { final color = highlighted ? Colors.white : AppColors.ink; return PremiumCard(color: highlighted ? AppColors.plum2 : AppColors.surface, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Text(name, style: TextStyle(fontWeight: FontWeight.w900, color: color)), const Spacer(), if (badge != null) Badge(badge!, color: highlighted ? Colors.white24 : AppColors.lavender, textColor: highlighted ? Colors.white : AppColors.plum)]), const SizedBox(height: 10), Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(price, style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900, color: color)), const SizedBox(width: 6), Text(label, style: TextStyle(color: highlighted ? Colors.white70 : AppColors.muted, fontWeight: FontWeight.w700))]), const SizedBox(height: 10), ...bullets.map((b) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(children: [Icon(Icons.check_circle_outline_rounded, size: 14, color: highlighted ? Colors.white : AppColors.plum2), const SizedBox(width: 8), Expanded(child: Text(b, style: body.copyWith(color: highlighted ? Colors.white : AppColors.ink, fontSize: 12.5)))]))), if (highlighted) ...[const SizedBox(height: 12), const SecondaryButton(label: 'Get Premium Plan')] else const SizedBox.shrink()])); }
}

class SavedReflectionsPage extends StatelessWidget { const SavedReflectionsPage({super.key}); @override Widget build(BuildContext context) => SimpleListPage(title: 'Saved Reflections', subtitle: 'Return to the thoughts and guidance that mattered most.', cards: const [('Before you send the message', 'Pause long enough to know whether this is clarity or fear.'), ('What safety sounds like', 'The goal is not to win the conversation. The goal is to become safe enough to have it.')]); }
class InsightsPage extends StatelessWidget { const InsightsPage({super.key}); @override Widget build(BuildContext context) => SimpleListPage(title: 'Georgia’s Insights', subtitle: 'Thoughtful reminders for your relationship journey.', cards: const [('Slow down before you react.', 'The most important conversation is often the one you do not rush.'), ('Pressure rarely creates closeness.', 'If someone already feels overwhelmed, more intensity usually creates more distance.'), ('Reconnection starts with safety.', 'Before asking for another chance, become someone easier to be honest with.'), ('Clarity is an act of care.', 'Knowing what you want before you speak protects both you and the person you’re trying to reach.')]); }

class SimpleListPage extends StatelessWidget {
  const SimpleListPage({super.key, required this.title, required this.subtitle, required this.cards});
  final String title, subtitle;
  final List<(String, String)> cards;
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: h1), Text(subtitle, style: body), const SizedBox(height: 18), ...cards.map((c) => PremiumCard(child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const SoftIcon(Icons.bookmark_border_rounded, size: 17), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(c.$1, style: const TextStyle(fontWeight: FontWeight.w900)), const SizedBox(height: 8), Text(c.$2, style: body)]))]))), PremiumCard(color: AppColors.lavender, child: Text('Reflections you bookmark during your journey will appear here.', style: body, textAlign: TextAlign.center))]));
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Notifications', style: h1), Text('Choose what you want to hear about.', style: body), const SizedBox(height: 20), PremiumCard(padding: EdgeInsets.zero, child: Column(children: const [SwitchRow(title: 'Review completed', subtitle: 'Receive a notification when your Georgia Review is ready.', value: true), SwitchRow(title: 'Weekly insights', subtitle: 'Receive gentle reminders and relationship reflections.', value: true), SwitchRow(title: 'Account and payment updates', subtitle: 'Important updates about your plan and purchases.', value: false)]))]));
}

class SwitchRow extends StatelessWidget { const SwitchRow({super.key, required this.title, required this.subtitle, required this.value}); final String title, subtitle; final bool value; @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(14), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w900)), Text(subtitle, style: body)])), Switch(value: value, onChanged: (_) {}, activeColor: AppColors.plum)])); }

class PrivacySecurityPage extends StatelessWidget { const PrivacySecurityPage({super.key}); @override Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Privacy & Security', style: h1), const SizedBox(height: 14), NoticeCard(text: 'Your relationship details deserve privacy. Reconnect is designed to keep your personal journey private and protected.'), MenuGroup(rows: [MenuItemData('Privacy Policy', Icons.privacy_tip_outlined, Routes.privacyPolicy), MenuItemData('Terms of Service', Icons.description_outlined, Routes.terms), MenuItemData('Contact Support', Icons.support_agent_rounded, Routes.help)])])); }

class PrivacyPolicyPage extends StatelessWidget { const PrivacyPolicyPage({super.key}); @override Widget build(BuildContext context) => LegalPage(title: 'Privacy Policy', sections: const [('Your privacy matters', 'Reconnect is built around personal relationship guidance, which means your information should be handled with care.'), ('Information we collect', 'We may collect account details, relationship submissions, screenshots you choose to upload, chat history, saved reflections, and payment-related status.'), ('Relationship submissions and screenshots', 'Only upload content you have the right to share. Avoid illegal, explicit, unsafe, or highly sensitive material unrelated to relationship context.'), ('How your information is used', 'Your information is used to provide app features, personalize guidance, process reviews, manage your account, improve the experience, and provide support.'), ('Account data', 'Your account may include your name, email, plan status, preferences, and app activity.')]); }
class PrivacyPolicyContinuedPage extends StatelessWidget { const PrivacyPolicyContinuedPage({super.key}); @override Widget build(BuildContext context) => LegalPage(title: 'Privacy Policy', subtitle: 'Continued', sections: const [('Account data', 'Your account may include your name, email, plan status, preferences, and app activity.'), ('Payments', 'Payments and subscriptions may be handled through external providers. Reconnect does not need to display full payment card details inside the app.'), ('Data deletion', 'You may request account deletion through the app. Some records may need to be retained for legal, billing, or safety reasons where required.'), ('Contact', 'support@reconnectsterling.com')]); }
class TermsPage extends StatelessWidget { const TermsPage({super.key}); @override Widget build(BuildContext context) => LegalPage(title: 'Terms of Service', sections: const [('Use of the app', 'Reconnect is intended for personal emotional guidance, relationship reflection, and educational support.'), ('Emotional guidance disclaimer', 'Reconnect does not replace licensed therapy, medical care, legal advice, emergency services, or professional crisis support.'), ('No emergency services', 'If you are in danger, at risk of self-harm, or facing an emergency, contact local emergency services immediately.'), ('Subscriptions', 'Monthly plans provide access to selected app features according to your current plan.'), ('Georgia Review purchases', 'Georgia Review packages are one-time purchases for asynchronous relationship analysis and are separate from monthly subscriptions.')]); }
class TermsContinuedPage extends StatelessWidget { const TermsContinuedPage({super.key}); @override Widget build(BuildContext context) => LegalPage(title: 'Terms of Service', subtitle: 'Continued', sections: const [('Georgia Review purchases', 'Georgia Review packages are one-time purchases for asynchronous relationship analysis and are separate from monthly subscriptions.'), ('User responsibility', 'You are responsible for the information you submit and for the decisions you make based on any guidance you receive.'), ('Account termination', 'Reconnect may restrict or terminate accounts that misuse the platform, violate policies, or submit unsafe content.'), ('Contact', 'support@reconnectsterling.com')]); }

class LegalPage extends StatelessWidget {
  const LegalPage({super.key, required this.title, required this.sections, this.subtitle});
  final String title;
  final String? subtitle;
  final List<(String, String)> sections;
  @override
  Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: h1), if (subtitle != null) Text(subtitle!, style: body), const SizedBox(height: 18), ...sections.map((s) => PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.$1.toUpperCase(), style: small.copyWith(color: AppColors.plum, fontWeight: FontWeight.w900)), const SizedBox(height: 8), Text(s.$2, style: body)])))]));
}

class HelpCenterPage extends StatelessWidget { const HelpCenterPage({super.key}); @override Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Help Center', style: h1), Text('Answers to common questions.', style: body), const SizedBox(height: 18), ...['What is Reconnect?', 'Is Georgia’s AI Guide a real person?', 'What is Georgia Review?', 'How do subscriptions work?', 'Can I upload screenshots?', 'How do I delete my account?'].map((q) => PremiumCard(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), margin: const EdgeInsets.only(bottom: 10), child: Row(children: [Expanded(child: Text(q, style: const TextStyle(fontWeight: FontWeight.w900))), const Icon(Icons.expand_more_rounded, color: AppColors.muted)]))), const SizedBox(height: 10), PrimaryButton(label: 'Contact Support') ])); }

class AboutPage extends StatelessWidget { const AboutPage({super.key}); @override Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [Text('About Reconnect', style: h1), const SizedBox(height: 28), const SoftIcon(Icons.favorite_border_rounded, bg: AppColors.plum, color: Colors.white, size: 30), const SizedBox(height: 14), Text('Reconnect', style: h2), Text('with Georgia Sterling', style: body), const SizedBox(height: 24), PremiumCard(child: Text('Reconnect with Georgia Sterling is designed to help people find clarity, emotional stability, and healthier direction during relationship challenges.\n\nGeorgia’s guidance style is warm, honest, emotionally mature, and focused on helping people make better relationship decisions.', style: body.copyWith(color: AppColors.ink))), NoticeCard(text: 'Reconnect provides emotional guidance and educational support. It is not a substitute for emergency help, medical care, legal advice, or licensed therapy.'), PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('CONTACT', style: small), const SizedBox(height: 6), const Text('support@reconnectsterling.com', style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.plum))]))])); }

class DeleteAccountPage extends StatelessWidget { const DeleteAccountPage({super.key}); @override Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Delete Account Request', style: h1), const SizedBox(height: 12), Text('We’re sorry to see you go. You can request account deletion and our support team will help process your request.', style: body), const SizedBox(height: 18), PremiumCard(color: const Color(0xFFFFEEF1), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Row(children: [Icon(Icons.warning_amber_rounded, color: AppColors.danger), SizedBox(width: 10), Text('Before you continue', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w900))]), const SizedBox(height: 14), ...['Your profile and account information', 'All submitted Georgia Reviews', 'Conversation history', 'Saved reflections and program progress'].map((e) => Padding(padding: const EdgeInsets.only(bottom: 7), child: Text('• $e', style: body.copyWith(color: AppColors.danger)))), const Text('This action cannot be undone.', style: TextStyle(fontWeight: FontWeight.w900))])), SecondaryButton(label: 'Contact Support to Delete'), const SizedBox(height: 12), SecondaryButton(label: 'Back to Profile', onTap: () => Navigator.pushNamed(context, Routes.profile))])); }

class CommunityPage extends StatelessWidget { const CommunityPage({super.key}); @override Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Community', style: h1), Text('A private space for shared growth and emotional clarity.', style: body), const SizedBox(height: 12), SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: const [ChipPill('All', selected: true), ChipPill('Breakup'), ChipPill('Marriage'), ChipPill('No Contact'), ChipPill('Reconnection'), ChipPill('Healing')])), CommunityPost(title: 'How I stopped reacting from panic', tag: 'Healing', preview: 'Today I waited before sending the message, and for the first time I felt more in control.', likes: 12), CommunityPost(title: 'No contact gave me space to think', tag: 'No Contact', preview: 'I realized I was using every message to chase reassurance. The silence taught me something.', likes: 8), CommunityPost(title: 'What helped us rebuild after silence', tag: 'Reconnection', preview: 'We didn’t talk for three weeks. When we finally did, I led with curiosity instead of defense.', likes: 21), PrimaryButton(label: 'Write a Reflection', onTap: () => Navigator.pushNamed(context, Routes.writeReflection))])); }

class CommunityPost extends StatelessWidget { const CommunityPost({super.key, required this.title, required this.tag, required this.preview, required this.likes}); final String title, tag, preview; final int likes; @override Widget build(BuildContext context) => PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [const SoftIcon(Icons.person_outline_rounded, size: 16), const SizedBox(width: 8), Text('Anonymous · 2h ago', style: small), const Spacer(), Badge(tag)]), const SizedBox(height: 12), Text(title, style: const TextStyle(fontWeight: FontWeight.w900)), const SizedBox(height: 6), Text(preview, style: body), const SizedBox(height: 10), Row(children: [const Icon(Icons.favorite_border_rounded, size: 14, color: AppColors.muted), const SizedBox(width: 6), Text('$likes', style: small)])])); }

class WriteReflectionPage extends StatelessWidget { const WriteReflectionPage({super.key}); @override Widget build(BuildContext context) => AppShell(showBack: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Write a Reflection', style: h1), Text('Share what has helped or shifted for you.', style: body), const SizedBox(height: 18), Text('CATEGORY', style: small), Wrap(children: const [ChipPill('Healing'), ChipPill('Breakup'), ChipPill('No Contact'), ChipPill('Reconnection'), ChipPill('Marriage')]), const SizedBox(height: 18), Text('YOUR REFLECTION', style: small), const AppInput(hint: 'What helped you? What shifted? Write freely.', maxLines: 6), Align(alignment: Alignment.centerRight, child: Text('0 / 500', style: small)), NoticeCard(text: 'Please avoid personal identifying details. Posts may be reviewed for safety before publishing.'), PrimaryButton(label: 'Submit Reflection'), const SizedBox(height: 12), SecondaryButton(label: 'Cancel', onTap: () => Navigator.pop(context))])); }
