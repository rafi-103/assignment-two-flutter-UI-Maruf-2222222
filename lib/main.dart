import 'package:flutter/material.dart';

void main() => runApp(const StudentDashboardApp());

const Color brandBlue = Color(0xFF2864F0);
const Color ink = Color(0xFF17233C);
const Color muted = Color(0xFF71809B);
const Color pageBg = Color(0xFFF6F8FC);
const Color line = Color(0xFFE5EAF2);

class StudentInfo {
  static const name = 'Maruf';
  static const initials = 'M';
  static const id = '2222222';
  static const email = '2222222@iub.edu.bd';
  static const phone = '01639788256';
  static const department = 'Computer Science and Engineering';
  static const semester = '11th semester';
}

class StudyTask {
  StudyTask({
    required this.title,
    required this.course,
    required this.due,
    required this.priority,
    this.done = false,
  });

  final String title;
  final String course;
  final String due;
  final String priority;
  bool done;
}

class StudentDashboardApp extends StatefulWidget {
  const StudentDashboardApp({super.key});

  @override
  State<StudentDashboardApp> createState() => _StudentDashboardAppState();
}

class _StudentDashboardAppState extends State<StudentDashboardApp> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maruf | Study Dashboard',
      debugShowCheckedModeBanner: false,
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandBlue,
          brightness: Brightness.light,
          surface: Colors.white,
        ),
        fontFamily: 'Roboto',
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandBlue,
          brightness: Brightness.dark,
        ),
      ),
      home: DashboardShell(
        onDarkModeChanged: (value) => setState(() => darkMode = value),
        darkMode: darkMode,
      ),
    );
  }
}

class DashboardShell extends StatefulWidget {
  const DashboardShell({
    super.key,
    required this.onDarkModeChanged,
    required this.darkMode,
  });

  final ValueChanged<bool> onDarkModeChanged;
  final bool darkMode;

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  late final PageController _pageController;
  int _selectedIndex = 0;

  final List<StudyTask> tasks = [
    StudyTask(
      title: 'Lab 6: Navigation and routing',
      course: 'CSE 464',
      due: 'Today, 11:59 PM',
      priority: 'High',
    ),
    StudyTask(
      title: 'Read chapter 7: Normalization',
      course: 'CSE 303',
      due: 'Tomorrow, 5:00 PM',
      priority: 'Medium',
    ),
    StudyTask(
      title: 'Submit quiz 3 reflection',
      course: 'MAT 212',
      due: 'Today, 2:00 PM',
      priority: 'Low',
      done: true,
    ),
    StudyTask(
      title: 'ER diagram for library system',
      course: 'CSE 303',
      due: 'Tomorrow, 5:00 PM',
      priority: 'Medium',
    ),
    StudyTask(
      title: 'Watch lecture 9',
      course: 'CSE 464',
      due: 'Tomorrow, 8:00 PM',
      priority: 'Low',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    setState(() => _selectedIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(tasks: tasks, onTasksTap: () => _goToPage(1)),
      TasksPage(tasks: tasks),
      ProfilePage(
        darkMode: widget.darkMode,
        onDarkModeChanged: widget.onDarkModeChanged,
      ),
      const ProgressPage(),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageView(
          controller: _pageController,
          onPageChanged: _onPageChanged,
          children: pages,
        ),
      ),
      bottomNavigationBar: DashboardNavigation(
        selectedIndex: _selectedIndex,
        onTap: _goToPage,
      ),
    );
  }
}

class DashboardNavigation extends StatelessWidget {
  const DashboardNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  static const items = [
    (Icons.home_outlined, Icons.home_rounded, 'Home'),
    (Icons.check_box_outlined, Icons.check_box_rounded, 'Tasks'),
    (Icons.person_outline_rounded, Icons.person_rounded, 'Profile'),
    (Icons.bar_chart_outlined, Icons.bar_chart_rounded, 'Progress'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(top: BorderSide(color: isDark ? Colors.white12 : line)),
      ),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 18),
      child: Row(
        children: List.generate(items.length, (index) {
          final active = selectedIndex == index;
          final item = items[index];
          return Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => onTap(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: active
                            ? brandBlue.withOpacity(.14)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        active ? item.$2 : item.$1,
                        size: 21,
                        color: active ? brandBlue : muted,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.$3,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? brandBlue : muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.tasks, required this.onTasksTap});
  final List<StudyTask> tasks;
  final VoidCallback onTasksTap;

  @override
  Widget build(BuildContext context) {
    final upcoming = tasks.where((task) => !task.done).take(2).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      children: [
        Row(
          children: [
            const Avatar(size: 42),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Good morning,',
                      style: TextStyle(color: muted, fontSize: 11)),
                  Text(
                    StudentInfo.name,
                    style: const TextStyle(
                      color: brandBlue,
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              onPressed: () => _message(context, 'You are all caught up!'),
              icon: const Icon(Icons.notifications_none_rounded),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            DayLabel(day: 'Mon', date: '9'),
            DayLabel(day: 'Tue', date: '10'),
            DayLabel(day: 'Wed', date: '11'),
            DayLabel(day: 'Thu', date: '12'),
            DayLabel(day: 'Fri', date: '13', active: true),
            DayLabel(day: 'Sat', date: '14'),
            DayLabel(day: 'Sun', date: '15'),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2864F0), Color(0xFF2446B6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("TODAY'S STUDY GOAL",
                  style: TextStyle(color: Colors.white70, fontSize: 9)),
              const SizedBox(height: 8),
              const Text(
                '2h 15m',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 25,
                ),
              ),
              const Text('of 3h', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 13),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: const LinearProgressIndicator(
                  value: .75,
                  minHeight: 6,
                  backgroundColor: Color(0x6689A7F8),
                  valueColor: AlwaysStoppedAnimation(Colors.white),
                ),
              ),
              const SizedBox(height: 10),
              const Text('3 tasks due today · 6 day streak',
                  style: TextStyle(color: Colors.white, fontSize: 10)),
            ],
          ),
        ),
        const SizedBox(height: 21),
        SectionHeading(title: 'Due soon', action: 'See all', onTap: onTasksTap),
        const SizedBox(height: 9),
        ...upcoming.map((task) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TaskPreview(task: task),
            )),
        const SizedBox(height: 12),
        SectionHeading(
          title: "Today's classes",
          action: 'Timetable',
          onTap: () => _message(context, 'Your timetable is up to date.'),
        ),
        const SizedBox(height: 9),
        Row(
          children: const [
            Expanded(
              child: ClassCard(
                time: '10:00 AM',
                course: 'CSE 464',
                room: 'Room 7012',
                color: Color(0xFFEDF4FF),
              ),
            ),
            SizedBox(width: 9),
            Expanded(
              child: ClassCard(
                time: '1:30 PM',
                course: 'MAT 212',
                room: 'Room 3021',
                color: Color(0xFFEAFBF4),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class TasksPage extends StatefulWidget {
  const TasksPage({super.key, required this.tasks});
  final List<StudyTask> tasks;

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TextEditingController searchController = TextEditingController();
  String query = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _addTask() async {
    final controller = TextEditingController();
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add a task'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Prepare database assignment',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (_) => Navigator.pop(context, controller.text.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Add task'),
          ),
        ],
      ),
    );
    if (title != null && title.isNotEmpty && mounted) {
      setState(() {
        widget.tasks.insert(
          0,
          StudyTask(
            title: title,
            course: 'PERSONAL',
            due: 'No deadline set',
            priority: 'Low',
          ),
        );
      });
    }
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.tasks
        .where((t) =>
            t.title.toLowerCase().contains(query.toLowerCase()) ||
            t.course.toLowerCase().contains(query.toLowerCase()))
        .toList();
    final today = filtered.where((t) => t.due.startsWith('Today')).toList();
    final tomorrow =
        filtered.where((t) => !t.due.startsWith('Today')).toList();

    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 100),
          children: [
            const PageTitle(title: 'Tasks', icon: Icons.calendar_month_outlined),
            const SizedBox(height: 16),
            TextField(
              controller: searchController,
              onChanged: (value) => setState(() => query = value),
              decoration: InputDecoration(
                hintText: 'Search tasks, courses...',
                prefixIcon: const Icon(Icons.search, size: 19),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: line),
                ),
              ),
            ),
            const SizedBox(height: 18),
            TaskGroup(
              heading: 'TODAY · FRI, 13 NOV',
              count: today.length,
              tasks: today,
              onChanged: () => setState(() {}),
            ),
            const SizedBox(height: 18),
            TaskGroup(
              heading: 'UPCOMING',
              count: tomorrow.length,
              tasks: tomorrow,
              onChanged: () => setState(() {}),
            ),
            if (filtered.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text('No tasks match your search.',
                      style: TextStyle(color: muted)),
                ),
              ),
          ],
        ),
        Positioned(
          right: 20,
          bottom: 22,
          child: FloatingActionButton(
            onPressed: _addTask,
            backgroundColor: brandBlue,
            foregroundColor: Colors.white,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      children: [
        const PageTitle(title: 'Profile', icon: Icons.settings_outlined),
        const SizedBox(height: 23),
        const Center(child: Avatar(size: 78)),
        const SizedBox(height: 12),
        Center(
          child: Text(
            StudentInfo.name,
            style: const TextStyle(
              color: brandBlue,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
        ),
        const SizedBox(height: 3),
        const Center(
          child: Text(
            StudentInfo.id,
            style: TextStyle(color: muted, fontSize: 11),
          ),
        ),
        const SizedBox(height: 25),
        const Text('Personal details',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
        const SizedBox(height: 9),
        InfoCard(rows: const [
          InfoRow(Icons.badge_outlined, 'Student ID', StudentInfo.id),
          InfoRow(Icons.mail_outline, 'Email', StudentInfo.email),
          InfoRow(Icons.call_outlined, 'Phone', StudentInfo.phone),
          InfoRow(Icons.school_outlined, 'Department', StudentInfo.department),
          InfoRow(Icons.calendar_month_outlined, 'Semester', StudentInfo.semester),
        ]),
        const SizedBox(height: 20),
        const Text('Preferences',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
        const SizedBox(height: 9),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: line),
          ),
          child: Column(
            children: [
              SwitchListTile(
                value: notifications,
                onChanged: (v) => setState(() => notifications = v),
                secondary: const Icon(Icons.notifications_none, color: brandBlue),
                title: const Text('Notifications',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                dense: true,
              ),
              const Divider(height: 1, indent: 14, endIndent: 14, color: line),
              ListTile(
                dense: true,
                leading: const Icon(Icons.access_time, color: brandBlue),
                title: const Text('Study reminder',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                trailing: const Text('8:00 PM  ›',
                    style: TextStyle(color: muted, fontSize: 11)),
                onTap: () => _message(context, 'Your study reminder is set for 8:00 PM.'),
              ),
              const Divider(height: 1, indent: 14, endIndent: 14, color: line),
              SwitchListTile(
                value: widget.darkMode,
                onChanged: widget.onDarkModeChanged,
                secondary: const Icon(Icons.dark_mode_outlined, color: brandBlue),
                title: const Text('Dark mode',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                dense: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 17),
        OutlinedButton(
          onPressed: () => _message(context, 'You have been logged out (demo).'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.redAccent,
            side: const BorderSide(color: line),
            minimumSize: const Size.fromHeight(45),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Log out'),
        ),
      ],
    );
  }
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      children: [
        const PageTitle(title: 'Progress', icon: Icons.calendar_month_outlined),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(color: line),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.chevron_left, color: muted, size: 18),
              Text('This week · 9 to 15 Nov',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
              Icon(Icons.chevron_right, color: muted, size: 18),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(child: MetricCard(icon: Icons.access_time, value: '9h 21m', label: 'Studied', tint: Color(0xFFEAF1FF))),
            SizedBox(width: 8),
            Expanded(child: MetricCard(icon: Icons.task_alt, value: '14', label: 'Tasks done', tint: Color(0xFFE3F9EF))),
            SizedBox(width: 8),
            Expanded(child: MetricCard(icon: Icons.local_fire_department_outlined, value: '6 days', label: 'Streak', tint: Color(0xFFFFF3D7))),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(color: line),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('This week', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
                  Text('78%', style: TextStyle(color: brandBlue, fontWeight: FontWeight.w800, fontSize: 11)),
                ],
              ),
              const SizedBox(height: 7),
              const Text('9h 21m of 12h goal',
                  style: TextStyle(color: muted, fontSize: 10)),
              const SizedBox(height: 10),
              const ProgressBar(value: .78),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1F8EF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('↗ +18% vs last week',
                    style: TextStyle(color: Color(0xFF159B70), fontSize: 9, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('Courses',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
        const SizedBox(height: 9),
        const CourseProgress(code: '464', title: 'CSE 464 · Mobile Dev', subtitle: 'Next: Lab 6, today', value: .72, percent: '72%', color: brandBlue),
        const CourseProgress(code: '303', title: 'CSE 303 · Databases', subtitle: 'Next: ER diagram, Sat', value: .58, percent: '58%', color: Color(0xFFF29A25)),
        const CourseProgress(code: '212', title: 'MAT 212 · Linear Algebra', subtitle: 'Next: Problem set 4, Mon', value: .84, percent: '84%', color: Color(0xFF18B987)),
      ],
    );
  }
}

class Avatar extends StatelessWidget {
  const Avatar({super.key, this.size = 42});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Color(0xFF69A5FF), brandBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Text(
        StudentInfo.initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * .36,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class PageTitle extends StatelessWidget {
  const PageTitle({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          ),
          IconButton.filledTonal(
            onPressed: () => _message(context, '$title options'),
            icon: Icon(icon, size: 19),
          ),
        ],
      );
}

class DayLabel extends StatelessWidget {
  const DayLabel({super.key, required this.day, required this.date, this.active = false});
  final String day;
  final String date;
  final bool active;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: active ? brandBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: active
              ? [BoxShadow(color: brandBlue.withOpacity(.25), blurRadius: 8, offset: const Offset(0, 3))]
              : null,
        ),
        child: Column(
          children: [
            Text(day, style: TextStyle(fontSize: 9, color: active ? Colors.white70 : muted)),
            const SizedBox(height: 4),
            Text(date, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: active ? Colors.white : ink)),
          ],
        ),
      );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, required this.action, required this.onTap});
  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
          TextButton(
            onPressed: onTap,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(action, style: const TextStyle(color: brandBlue, fontSize: 10)),
          ),
        ],
      );
}

class TaskPreview extends StatelessWidget {
  const TaskPreview({super.key, required this.task});
  final StudyTask task;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: line),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Container(width: 3, height: 31, decoration: BoxDecoration(color: _priorityColor(task.priority), borderRadius: BorderRadius.circular(5))),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text('${task.course} · ${task.due}', style: const TextStyle(fontSize: 9, color: muted)),
                ],
              ),
            ),
            PriorityPill(priority: task.priority),
          ],
        ),
      );
}

class ClassCard extends StatelessWidget {
  const ClassCard({super.key, required this.time, required this.course, required this.room, required this.color});
  final String time, course, room;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(13)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(time, style: const TextStyle(color: brandBlue, fontSize: 9, fontWeight: FontWeight.w700)),
            const SizedBox(height: 7),
            Text(course, style: const TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w800)),
            const SizedBox(height: 3),
            Text(room, style: const TextStyle(color: muted, fontSize: 9)),
          ],
        ),
      );
}

class TaskGroup extends StatelessWidget {
  const TaskGroup({super.key, required this.heading, required this.count, required this.tasks, required this.onChanged});
  final String heading;
  final int count;
  final List<StudyTask> tasks;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(heading, style: const TextStyle(color: muted, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: .4)),
              Text('$count TASK${count == 1 ? '' : 'S'}', style: const TextStyle(color: brandBlue, fontSize: 9, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 8),
          ...tasks.map((task) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    border: Border.all(color: line),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: task.done,
                        onChanged: (v) {
                          task.done = v ?? false;
                          onChanged();
                        },
                        visualDensity: VisualDensity.compact,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              task.title,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                decoration: task.done ? TextDecoration.lineThrough : null,
                                color: task.done ? muted : null,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text('${task.course} · ${task.due}',
                                style: const TextStyle(color: muted, fontSize: 9)),
                          ],
                        ),
                      ),
                      PriorityPill(priority: task.priority),
                    ],
                  ),
                ),
              )),
        ],
      );
}

class PriorityPill extends StatelessWidget {
  const PriorityPill({super.key, required this.priority});
  final String priority;

  @override
  Widget build(BuildContext context) {
    final color = _priorityColor(priority);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(.13), borderRadius: BorderRadius.circular(20)),
      child: Text(priority, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w700)),
    );
  }
}

Color _priorityColor(String priority) {
  switch (priority) {
    case 'High':
      return const Color(0xFFEF476F);
    case 'Medium':
      return const Color(0xFFF29A25);
    default:
      return const Color(0xFF18B987);
  }
}

class InfoRow {
  const InfoRow(this.icon, this.label, this.value);
  final IconData icon;
  final String label;
  final String value;
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.rows});
  final List<InfoRow> rows;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: line),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 11),
                child: Row(
                  children: [
                    Icon(rows[i].icon, color: brandBlue, size: 17),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 82,
                      child: Text(rows[i].label,
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        rows[i].value,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 10, color: brandBlue, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              if (i != rows.length - 1) const Divider(height: 1, color: line),
            ],
          ],
        ),
      );
}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.icon, required this.value, required this.label, required this.tint});
  final IconData icon;
  final String value, label;
  final Color tint;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: line),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(7)),
              child: Icon(icon, size: 14, color: brandBlue),
            ),
            const SizedBox(height: 9),
            Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(color: muted, fontSize: 8)),
          ],
        ),
      );
}

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key, required this.value, this.color = brandBlue});
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: value,
          minHeight: 5,
          backgroundColor: const Color(0xFFE2E8F1),
          valueColor: AlwaysStoppedAnimation(color),
        ),
      );
}

class CourseProgress extends StatelessWidget {
  const CourseProgress({super.key, required this.code, required this.title, required this.subtitle, required this.value, required this.percent, required this.color});
  final String code, title, subtitle, percent;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: line),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Container(
              width: 37,
              height: 37,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(10)),
              child: Text(code, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 10)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800))),
                      Text(percent, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(subtitle, style: const TextStyle(color: muted, fontSize: 9)),
                  const SizedBox(height: 7),
                  ProgressBar(value: value, color: color),
                ],
              ),
            ),
          ],
        ),
      );
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
