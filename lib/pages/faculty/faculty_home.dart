import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math';
import '../common/task_page.dart' as task_mgr;
import '../common/inbox_page.dart' as inbox_msg;
import '../common/my_account_page.dart' as my_acc;
import '../complaints/raise_complaint_page.dart' as raise_comp;

// ─────────────────────────────────────────
// COLOUR PALETTE — Violet/Faculty Theme
// ─────────────────────────────────────────
class FacultyColors {
  static const bg          = Color(0xFF06030F);
  static const bgCard      = Color(0xFF0F0822);
  static const bgCard2     = Color(0xFF160D2F);
  static const border      = Color(0x1AA78BFA);
  static const borderGlow  = Color(0x33A78BFA);

  static const primary     = Color(0xFFA78BFA);
  static const primaryLight= Color(0xFFC7B5FF);
  static const primaryDark = Color(0xFF7C3AED);
  static const secondary   = Color(0xFFDB2777);
  static const accent      = Color(0xFFF472B6);
  static const green       = Color(0xFF10B981);
  static const amber       = Color(0xFFF59E0B);
  static const red         = Color(0xFFEF4444);
  static const blue        = Color(0xFF3B82F6);

  static const textPrimary = Color(0xFFF3F0FF);
  static const textSec     = Color(0xFFAAA3DB);
  static const textMuted   = Color(0xFF5E4B8C);

  static const gradPrimary = [Color(0xFFA78BFA), Color(0xFF7C3AED)];
  static const gradSecondary = [Color(0xFFDB2777), Color(0xFFF472B6)];
}

// ─────────────────────────────────────────
// NAV ITEM MODEL
// ─────────────────────────────────────────
class NavItem {
  final IconData icon;
  final String label;
  final String section;
  final String? badge;
  NavItem({required this.icon, required this.label, required this.section, this.badge});
}

// ─────────────────────────────────────────
// MAIN DASHBOARD PAGE
// ─────────────────────────────────────────
class FacultyDashboardPage extends StatefulWidget {
  const FacultyDashboardPage({super.key});

  @override
  State<FacultyDashboardPage> createState() => _FacultyDashboardPageState();
}

class _FacultyDashboardPageState extends State<FacultyDashboardPage>
    with SingleTickerProviderStateMixin {
  int _selectedNav = 0;
  bool _sidebarExpanded = false;
  late AnimationController _sidebarAnim;
  late Animation<double> _sidebarWidth;

  final List<String> _notices = [
    '📢 Faculty meeting scheduled for today at 3:00 PM in Seminar Hall.',
    '🌟 Submission deadline for Q2 research grants is June 15.',
    '📝 Semester final exam invigilation schedules are now published.',
    '🌱 Student feedback portal is open for all departments.',
  ];
  int _noticeIdx = 0;
  Timer? _noticeTimer;

  final List<NavItem> _navItems = [
    NavItem(icon: Icons.dashboard_rounded,  label: 'Overview',        section: 'main'),
    NavItem(icon: Icons.badge_rounded,      label: 'Faculty Info',    section: 'main'),
    NavItem(icon: Icons.task_alt_rounded,  label: 'Tasks',           section: 'main'),
    NavItem(icon: Icons.mail_rounded,      label: 'Inbox',           section: 'main'),
    NavItem(icon: Icons.account_box_rounded, label: 'My Account',    section: 'main'),
    NavItem(icon: Icons.campaign_rounded,  label: 'Raise Complaint', section: 'main'),
    
    NavItem(icon: Icons.class_rounded,     label: 'My Classes',      section: 'academic'),
    NavItem(icon: Icons.grade_rounded,     label: 'Grade Center',    section: 'academic', badge: '15'),
    NavItem(icon: Icons.schedule_rounded,  label: 'Invigilation',    section: 'academic'),
    NavItem(icon: Icons.calendar_today_rounded, label: 'Timetable',  section: 'academic'),
    
    NavItem(icon: Icons.announcement_rounded, label: 'Notices',      section: 'campus'),
    NavItem(icon: Icons.time_to_leave_rounded, label: 'Leave Apply',  section: 'campus'),
  ];

  @override
  void initState() {
    super.initState();
    _sidebarAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
    _sidebarWidth = Tween<double>(begin: 64, end: 208).animate(
        CurvedAnimation(parent: _sidebarAnim, curve: Curves.easeInOut));
    _noticeTimer = Timer.periodic(const Duration(seconds: 8), (_) {
      setState(() => _noticeIdx = (_noticeIdx + 1) % _notices.length);
    });
  }

  @override
  void dispose() {
    _sidebarAnim.dispose();
    _noticeTimer?.cancel();
    super.dispose();
  }

  void _toggleSidebar() {
    setState(() => _sidebarExpanded = !_sidebarExpanded);
    _sidebarExpanded ? _sidebarAnim.forward() : _sidebarAnim.reverse();
  }

  Widget _buildPage() {
    switch (_selectedNav) {
      case 0: return const FacultyOverviewPage();
      case 1: return const FacultyInfoPage();
      case 2: return const task_mgr.TaskManagerPage();
      case 3: return const inbox_msg.DMScreen();
      case 4: return const my_acc.ProfileRoot();
      case 5: return const raise_comp.HomeScreen();
      case 6: return const FacultyClassesPage();
      case 7: return const FacultyGradingPage();
      case 8: return const FacultyInvigilationPage();
      case 9: return const FacultyTimetablePage();
      case 10: return const FacultyNoticesPage();
      case 11: return const FacultyLeavePage();
      default: return const FacultyOverviewPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FacultyColors.bg,
      body: Stack(
        children: [
          // Background custom paint glow
          Positioned.fill(child: CustomPaint(painter: _BgGlowPainter())),

          Column(children: [
            // Announcement/Notice ticker bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  FacultyColors.primary.withOpacity(0.15),
                  FacultyColors.primaryDark.withOpacity(0.1),
                  FacultyColors.secondary.withOpacity(0.08),
                ]),
                border: Border(bottom: BorderSide(color: FacultyColors.primary.withOpacity(0.2))),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.volume_up, color: FacultyColors.primaryLight, size: 14),
                const SizedBox(width: 10),
                Flexible(child: Text(_notices[_noticeIdx],
                    style: const TextStyle(color: FacultyColors.primaryLight, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.3),
                    textAlign: TextAlign.center, overflow: TextOverflow.ellipsis)),
              ]),
            ),

            Expanded(child: Row(children: [
              // Sidebar
              AnimatedBuilder(
                animation: _sidebarWidth,
                builder: (ctx, _) => _Sidebar(
                  width: _sidebarWidth.value,
                  expanded: _sidebarExpanded,
                  navItems: _navItems,
                  selectedIndex: _selectedNav,
                  onItemTap: (i) => setState(() => _selectedNav = i),
                  onToggle: _toggleSidebar,
                ),
              ),

              // Main content
              Expanded(child: _buildPage()),
            ])),
          ]),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// BG GLOW PAINTER
// ─────────────────────────────────────────
class _BgGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..shader = RadialGradient(
      colors: [FacultyColors.primary.withOpacity(0.06), Colors.transparent],
    ).createShader(Rect.fromCircle(center: Offset(size.width * 0.1, size.height * 0.2), radius: 400));
    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.2), 400, p1);

    final p2 = Paint()..shader = RadialGradient(
      colors: [FacultyColors.secondary.withOpacity(0.04), Colors.transparent],
    ).createShader(Rect.fromCircle(center: Offset(size.width * 0.9, size.height * 0.8), radius: 350));
    canvas.drawCircle(Offset(size.width * 0.9, size.height * 0.8), 350, p2);
  }
  @override
  bool shouldRepaint(_) => false;
}

// ─────────────────────────────────────────
// SIDEBAR
// ─────────────────────────────────────────
class _Sidebar extends StatelessWidget {
  final double width;
  final bool expanded;
  final List<NavItem> navItems;
  final int selectedIndex;
  final ValueChanged<int> onItemTap;
  final VoidCallback onToggle;

  const _Sidebar({
    required this.width, required this.expanded,
    required this.navItems, required this.selectedIndex,
    required this.onItemTap, required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final sections = ['main', 'academic', 'campus'];
    final sectionLabels = {'main': 'Main Menu', 'academic': 'Academics', 'campus': 'Campus'};

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: FacultyColors.bgCard,
        border: Border(right: BorderSide(color: FacultyColors.border)),
      ),
      child: Column(children: [
        // Brand Header
        GestureDetector(
          onTap: onToggle,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: FacultyColors.border))),
            child: Row(children: [
              ShaderMask(
                shaderCallback: (b) => const LinearGradient(colors: FacultyColors.gradPrimary).createShader(b),
                child: const Icon(Icons.school_rounded, color: Colors.white, size: 26),
              ),
              if (expanded) ...[
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ShaderMask(
                    shaderCallback: (b) => const LinearGradient(colors: FacultyColors.gradPrimary).createShader(b),
                    child: const Text('UniBridge', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
                  ),
                  const Text('faculty portal', style: TextStyle(color: FacultyColors.textMuted, fontSize: 9)),
                ])),
              ],
            ]),
          ),
        ),

        // Navigation Items
        Expanded(child: SingleChildScrollView(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: sections.expand((sec) {
            final items = navItems.where((n) => n.section == sec).toList();
            return [
              if (expanded) Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                child: Text(sectionLabels[sec]!.toUpperCase(),
                    style: const TextStyle(color: FacultyColors.textMuted, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
              ) else const SizedBox(height: 8),
              ...items.map((item) {
                final idx = navItems.indexOf(item);
                final isActive = selectedIndex == idx;
                return _NavTile(item: item, isActive: isActive, expanded: expanded, onTap: () => onItemTap(idx));
              }),
              if (!expanded) const SizedBox(height: 4),
            ];
          }).toList(),
        ))),
      ]),
    );
  }
}

class _NavTile extends StatelessWidget {
  final NavItem item;
  final bool isActive;
  final bool expanded;
  final VoidCallback onTap;
  const _NavTile({required this.item, required this.isActive, required this.expanded, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      padding: EdgeInsets.symmetric(horizontal: expanded ? 12 : 0, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? FacultyColors.primary.withOpacity(0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border(left: BorderSide(
          color: isActive ? FacultyColors.primary : Colors.transparent,
          width: 2,
        )),
      ),
      child: Row(mainAxisAlignment: expanded ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
        Stack(children: [
          Icon(item.icon, size: 20, color: isActive ? FacultyColors.primary : FacultyColors.textMuted),
          if (item.badge != null) Positioned(
            top: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(color: FacultyColors.red, shape: BoxShape.circle),
              child: Text(item.badge!, style: const TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.w900)),
            ),
          ),
        ]),
        if (expanded) ...[
          const SizedBox(width: 10),
          Expanded(child: Text(item.label,
              style: TextStyle(color: isActive ? FacultyColors.primaryLight : FacultyColors.textSec,
                  fontSize: 12, fontWeight: FontWeight.w700),
              overflow: TextOverflow.ellipsis)),
        ],
      ]),
    ),
  );
}

// ─────────────────────────────────────────
// FACULTY OVERVIEW PAGE
// ─────────────────────────────────────────
class FacultyOverviewPage extends StatelessWidget {
  const FacultyOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Top Header
        Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ShaderMask(
              shaderCallback: (b) => const LinearGradient(colors: FacultyColors.gradPrimary).createShader(b),
              child: const Text('Welcome back, Prof. Sharma', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
            ),
            const Text('Department of Computer Science & Engineering', style: TextStyle(color: FacultyColors.textSec, fontSize: 12)),
          ]),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: FacultyColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: FacultyColors.primary.withOpacity(0.3)),
            ),
            child: Row(children: [
              Container(width: 7, height: 7, decoration: const BoxDecoration(color: FacultyColors.primary, shape: BoxShape.circle)),
              const SizedBox(width: 7),
              const Text('Active Session · Spring 2026', style: TextStyle(color: FacultyColors.primaryLight, fontSize: 11, fontWeight: FontWeight.w700)),
            ]),
          ),
        ]),
        
        const SizedBox(height: 24),

        // Faculty Stat Cards
        Row(children: [
          Expanded(child: _StatCard(icon: Icons.people, value: '128', label: 'Students Advised', delta: '4 tutor groups', color: FacultyColors.primary)),
          const SizedBox(width: 16),
          Expanded(child: _StatCard(icon: Icons.class_outlined, value: '4', label: 'Classes Today', delta: 'Next class at 10 AM', color: FacultyColors.blue)),
          const SizedBox(width: 16),
          Expanded(child: _StatCard(icon: Icons.assignment_turned_in, value: '15', label: 'Pending Gradings', delta: 'Avg: 4 days remaining', color: FacultyColors.amber)),
          const SizedBox(width: 16),
          Expanded(child: _StatCard(icon: Icons.science, value: '3', label: 'Active Researches', delta: '2 grants approved', color: FacultyColors.green)),
        ]),

        const SizedBox(height: 24),

        // Classes list + Research updates
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            flex: 6,
            child: _Card(
              title: '📅 Today\'s Classes Schedule',
              child: Column(children: [
                _classTile('CS-401: Artificial Intelligence', '09:00 AM - 10:30 AM · Lecture Hall 3', 'B.Tech CSE - 4th Yr', FacultyColors.primary),
                _classTile('CS-302: Database Systems Lab', '11:00 AM - 01:00 PM · CSE Lab A', 'B.Tech CSE - 3rd Yr', FacultyColors.blue),
                _classTile('CS-504: Advanced Machine Learning', '02:00 PM - 03:30 PM · PG Seminar Hall', 'M.Tech CSE - 1st Yr', FacultyColors.secondary),
                _classTile('CS-499: Senior Capstone Reviews', '04:00 PM - 05:00 PM · Staff Cabin #4', 'Project Groups', FacultyColors.green),
              ]),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            flex: 4,
            child: _Card(
              title: '📋 Quick Tasks & Deadlines',
              child: Column(children: [
                _noticeItem('Grade Mid-Term Exams', 'CS-401 Artificial Intelligence papers require evaluation by Friday.', 'High Priority', FacultyColors.amber),
                _noticeItem('Submit Research Budget Report', 'Submit project expansion proposal budgets to IT dean office.', 'Due: Jun 2', FacultyColors.primary),
                _noticeItem('Finalize Syllabus Plan', 'Upload lesson plans for upcoming winter crash courses.', 'Due: Jun 8', FacultyColors.green),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }

  Widget _classTile(String title, String time, String batch, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FacultyColors.bgCard2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FacultyColors.border),
      ),
      child: Row(children: [
        Container(
          width: 6, height: 42,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: FacultyColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(time, style: const TextStyle(color: FacultyColors.textSec, fontSize: 11)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
          child: Text(batch, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }

  Widget _noticeItem(String title, String desc, String badge, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(title, style: const TextStyle(color: FacultyColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w700)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(4)),
            child: Text(badge, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold)),
          ),
        ]),
        const SizedBox(height: 4),
        Text(desc, style: const TextStyle(color: FacultyColors.textSec, fontSize: 11, height: 1.4)),
        const Divider(color: FacultyColors.border, height: 16),
      ]),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final String delta;
  final Color color;
  const _StatCard({required this.icon, required this.value, required this.label, required this.delta, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: FacultyColors.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: FacultyColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 40, height: 40, decoration: BoxDecoration(
              color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 12),
        Text(value, style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w900, height: 1)),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: FacultyColors.textSec, fontSize: 11, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(delta, style: TextStyle(color: FacultyColors.textMuted, fontSize: 10)),
      ]),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final Widget child;
  const _Card({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: FacultyColors.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: FacultyColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title.toUpperCase(), style: const TextStyle(color: FacultyColors.textMuted, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        const SizedBox(height: 16),
        child,
      ]),
    );
  }
}

// Placeholder Pages for Menu switching
class FacultyInfoPage extends StatelessWidget { const FacultyInfoPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Faculty Profile Details Page', style: TextStyle(color: FacultyColors.textSec))); }
class FacultyClassesPage extends StatelessWidget { const FacultyClassesPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Manage Classes Schedule & Student List', style: TextStyle(color: FacultyColors.textSec))); }
class FacultyGradingPage extends StatelessWidget { const FacultyGradingPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Grading Hub — 15 Pending Student Reports', style: TextStyle(color: FacultyColors.textSec))); }
class FacultyInvigilationPage extends StatelessWidget { const FacultyInvigilationPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Invigilation & Duty Schedules', style: TextStyle(color: FacultyColors.textSec))); }
class FacultyTimetablePage extends StatelessWidget { const FacultyTimetablePage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Semester Complete Academic Timetable', style: TextStyle(color: FacultyColors.textSec))); }
class FacultyNoticesPage extends StatelessWidget { const FacultyNoticesPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Academic Notices Board & Memo logs', style: TextStyle(color: FacultyColors.textSec))); }
class FacultyLeavePage extends StatelessWidget { const FacultyLeavePage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Faculty Leave Application & Status Portal', style: TextStyle(color: FacultyColors.textSec))); }