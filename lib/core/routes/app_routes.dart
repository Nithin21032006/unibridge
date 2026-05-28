import 'package:flutter/material.dart';
import '../../pages/welcome_page.dart';
import '../../pages/login_page.dart';
import '../../pages/signup_page.dart';
import '../../pages/student_dashboard.dart' as student_dash;
import '../../pages/event_dashboard.dart' as event_dash;
import '../../pages/faculty_dashboard.dart' as faculty;
import '../../pages/resolve_complaint_page.dart' as resolve_comp;
import '../../pages/task_page.dart';

class AppRoutes {
  static const String welcome = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String studentHome = '/student-home';
  static const String facultyHome = '/faculty-home';
  static const String eventHome = '/event-home';
  static const String adminHome = '/admin-home';
  static const String taskManager = '/task-manager';

  static Map<String, WidgetBuilder> routes = {
    welcome: (context) => const WelcomePage(),
    login: (context) => const LoginPage(),
    signup: (context) => const SignupPage(),
    studentHome: (context) => const student_dash.StudentDashboard(),
    facultyHome: (context) => const faculty.FacultyDashboardPage(),
    eventHome: (context) => const event_dash.DashboardPage(),
    adminHome: (context) => const resolve_comp.ResolutionCentreScreen(),
    taskManager: (context) => const TaskManagerPage(),
  };
}
