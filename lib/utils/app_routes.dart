import 'package:flutter/material.dart';
import '../pages/auth/welcome_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/signup_page.dart';
import '../pages/student/student_dashboard.dart' as student_dash;
import '../pages/event/event_dashboard.dart' as event_dash;
import '../pages/faculty/faculty_home.dart' as faculty;
import '../pages/complaints/resolve_complaint_page.dart' as resolve_comp;
import '../pages/complaints/raise_complaint_page.dart' as raise_comp;
import '../pages/common/inbox_page.dart' as inbox_msg;
import '../pages/common/my_account_page.dart' as my_acc;
import '../pages/common/task_page.dart';

class AppRoutes {
  static const String welcome = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String studentHome = '/student-home';
  static const String facultyHome = '/faculty-home';
  static const String eventHome = '/event-home';
  static const String adminHome = '/admin-home';
  static const String taskManager = '/task-manager';
  static const String inbox = '/inbox';
  static const String profile = '/profile';
  static const String raiseComplaint = '/raise-complaint';

  static Map<String, WidgetBuilder> routes = {
    welcome: (context) => const WelcomePage(),
    login: (context) => const LoginPage(),
    signup: (context) => const SignupPage(),
    studentHome: (context) => const student_dash.StudentDashboard(),
    facultyHome: (context) => const faculty.FacultyDashboardPage(),
    eventHome: (context) => const event_dash.DashboardPage(),
    adminHome: (context) => const resolve_comp.ResolutionCentreScreen(),
    taskManager: (context) => const TaskManagerPage(),
    inbox: (context) => const inbox_msg.DMScreen(),
    profile: (context) => const my_acc.ProfileRoot(),
    raiseComplaint: (context) => const raise_comp.HomeScreen(),
  };
}
