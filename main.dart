import 'package:flutter/material.dart';

void main() {
  runApp(const ITStudentHelperApp());
}

class ITStudentHelperApp extends StatelessWidget {
  const ITStudentHelperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IT Year 1 Helper',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    SchedulePage(),      // 01 ตารางเรียนและตารางสอบ
    NotificationPage(),  // 02 แจ้งเตือนกำหนดส่งงาน/สอบ
    StudyMaterialPage(), // 03 ค้นหาและดาวน์โหลดสื่อการเรียน
    CalendarPage(),      // 04 ปฏิทินกิจกรรม
    ActivityPage(),      // 05 ลงทะเบียนและประวัติชั่วโมงกิจกรรม
    FaqSupportPage(),    // 06 FAQ และถามรุ่นพี่/อาจารย์
  ];

  final List<String> _titles = const [
    '01 ตารางเรียนและสอบ',
    '02 การแจ้งเตือน',
    '03 คลังสื่อการเรียน',
    '04 ปฏิทินกิจกรรม',
    '05 กิจกรรมของฉัน',
    '06 ช่วยเหลือ & FAQ',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex], style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.schedule), label: 'ตาราง'),
          NavigationDestination(icon: Icon(Icons.notifications_active), label: 'แจ้งเตือน'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'ชีตสรุป'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'ปฏิทิน'),
          NavigationDestination(icon: Icon(Icons.verified), label: 'ชั่วโมง'),
          NavigationDestination(icon: Icon(Icons.help_outline), label: 'FAQ'),
        ],
      ),
    );
  }
}

// =========================================================
// 01: ตารางเรียนและตารางสอบแบบเรียลไทม์
// =========================================================
class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  bool isExamTab = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !isExamTab ? Colors.indigo : Colors.grey[200],
                    foregroundColor: !isExamTab ? Colors.white : Colors.black87,
                  ),
                  onPressed: () => setState(() => isExamTab = false),
                  child: const Text('ตารางเรียน'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isExamTab ? Colors.indigo : Colors.grey[200],
                    foregroundColor: isExamTab ? Colors.white : Colors.black87,
                  ),
                  onPressed: () => setState(() => isExamTab = true),
                  child: const Text('ตารางสอบ'),
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('ภาคการศึกษาที่ 1/2569 (อัปเดตเรียลไทม์)',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: isExamTab
                ? [
                    _buildCard('01418111 Intro to CS', 'จันทร์ 19 ต.ค. 2569 | 09:00 - 12:00 น.', 'ห้อง LH-201', Colors.red.shade100),
                    _buildCard('01417111 Calculus I', 'พุธ 21 ต.ค. 2569 | 13:00 - 16:00 น.', 'ห้อง ศร.4-102', Colors.red.shade100),
                    _buildCard('01418112 Computer Programming', 'ศุกร์ 23 ต.ค. 2569 | 09:00 - 12:00 น.', 'ห้อง Lab Com 3', Colors.red.shade100),
                  ]
                : [
                    _buildCard('01418111 Intro to CS', 'วันจันทร์ | 09:00 - 12:00 น.', 'ห้อง IT-302', Colors.blue.shade100),
                    _buildCard('01417111 Calculus I', 'วันอังคาร | 13:00 - 15:00 น.', 'ห้อง ศร.2-204', Colors.green.shade100),
                    _buildCard('01418112 Computer Programming', 'วันพฤหัส | 09:00 - 12:00 น.', 'ห้อง Lab Com 1', Colors.orange.shade100),
                    _buildCard('01355101 English I', 'วันศุกร์ | 10:00 - 12:00 น.', 'ห้อง SC-105', Colors.purple.shade100),
                  ],
          ),
        ),
      ],
    );
  }

  Widget _buildCard(String title, String time, String room, Color color) {
    return Card(
      color: color,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.class_),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$time\n$room'),
        isThreeLine: true,
      ),
    );
  }
}

// =========================================================
// 02: แจ้งเตือนกำหนดส่งงาน (Deadline) และวันสอบล่วงหน้า
// =========================================================
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.amber.shade50,
          child: const ListTile(
            leading: Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 32),
            title: Text('ด่วน! ส่งงาน Lab 3 (Programming)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('กำหนดส่ง: พรุ่งนี้ เวลา 23:59 น.\nเหลือเวลาอีก 1 วัน'),
            isThreeLine: true,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          color: Colors.red.shade50,
          child: const ListTile(
            leading: Icon(Icons.event_busy, color: Colors.red, size: 32),
            title: Text('แจ้งเตือนสอบกลางภาค Calculus I', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('วันสอบ: พุธที่ 21 ต.ค. 2569\nอีก 3 วันจะถึงวันสอบ'),
            isThreeLine: true,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: const ListTile(
            leading: Icon(Icons.assignment, color: Colors.indigo, size: 32),
            title: Text('ส่งแบบฝึกหัดท้ายบท Intro to CS', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('กำหนดส่ง: วันศุกร์ที่ 23 ต.ค. 2569\nเหลือเวลาอีก 5 วัน'),
            isThreeLine: true,
          ),
        ),
        const Divider(height: 32),
        const ListTile(
          leading: Icon(Icons.settings),
          title: Text('ตั้งค่าการแจ้งเตือนล่วงหน้า'),
          subtitle: Text('แจ้งเตือนล่วงหน้า 3 วัน และ 1 วัน'),
          trailing: Switch(value: true, onChanged: null),
        ),
      ],
    );
  }
}

// =========================================================
// 03: ค้นหาและดาวน์โหลดสื่อการเรียนหรือชีตสรุปปี 1
// =========================================================
class StudyMaterialPage extends StatelessWidget {
  const StudyMaterialPage({super.key});

  @override
  Widget build(BuildContext context) {
    final materials = [
      {'title': 'สรุปกลางภาค Calculus I (ปี 1)', 'type': 'PDF • 2.4 MB', 'subject': '01417111'},
      {'title': 'สไลด์บทที่ 1-4 Intro to CS', 'type': 'PDF • 5.1 MB', 'subject': '01418111'},
      {'title': 'รวมโจทย์ฝึกเขียนภาษา Python', 'type': 'PDF • 1.8 MB', 'subject': '01418112'},
      {'title': 'ชีตสรุป Grammar English I', 'type': 'PDF • 1.2 MB', 'subject': '01355101'},
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'ค้นหาชื่อวิชา, รหัสวิชา, ชีตสรุป...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: materials.length,
              itemBuilder: (context, index) {
                final item = materials[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.picture_as_pdf, color: Colors.redAccent, size: 36),
                    title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${item['subject']} | ${item['type']}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.download_rounded, color: Colors.indigo),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('กำลังดาวน์โหลด: ${item['title']}')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// 04: ดูปฏิทินกิจกรรมทั้งหมดแยกตามประเภทและวันที่
// =========================================================
class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          children: [
            FilterChip(label: const Text('ทั้งหมด'), selected: true, onSelected: (_) {}),
            FilterChip(label: const Text('กิจกรรมคณะ'), selected: false, onSelected: (_) {}),
            FilterChip(label: const Text('กิจกรรมมหาวิทยาลัย'), selected: false, onSelected: (_) {}),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: CalendarDatePicker(
            initialDate: DateTime(2026, 10, 15),
            firstDate: DateTime(2026, 1, 1),
            lastDate: DateTime(2027, 12, 31),
            onDateChanged: (_) {},
          ),
        ),
        const SizedBox(height: 16),
        const Text('กิจกรรมในเดือนตุลาคม 2569', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        const ListTile(
          leading: CircleAvatar(backgroundColor: Colors.blue, child: Text('18', style: TextStyle(color: Colors.white))),
          title: Text('ค่ายติวกลางภาคเพื่อนช่วยเพื่อน IT'),
          subtitle: Text('กิจกรรมคณะ • ห้องประชุมใหญ่'),
        ),
        const ListTile(
          leading: CircleAvatar(backgroundColor: Colors.green, child: Text('25', style: TextStyle(color: Colors.white))),
          title: Text('งานเปิดบ้านและชมรมมหาวิทยาลัย'),
          subtitle: Text('กิจกรรมมหาวิทยาลัย • ลานกิจกรรมกลาง'),
        ),
      ],
    );
  }
}

// =========================================================
// 05: ลงทะเบียนเข้าร่วมกิจกรรมและตรวจสอบชั่วโมงกิจกรรม
// =========================================================
class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.indigo.shade50,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ชั่วโมงกิจกรรมสะสมของฉัน', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const LinearProgressIndicator(value: 0.5, minHeight: 12),
                const SizedBox(height: 8),
                const Text('ทำได้แล้ว 15 / 30 ชั่วโมง (50%)', style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('กิจกรรมที่เปิดรับลงทะเบียน', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            title: const Text('อบรม Basic Git & GitHub สำหรับปี 1', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('ได้รับ 3 ชั่วโมง • 28 ต.ค. 2569'),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ลงทะเบียนเข้าร่วมกิจกรรมเรียบร้อยแล้ว!')),
                );
              },
              child: const Text('ลงทะเบียน'),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('ประวัติการเข้าร่วมกิจกรรม', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const ListTile(
          leading: Icon(Icons.check_circle, color: Colors.green),
          title: Text('ปฐมนิเทศนิสิตใหม่ IT'),
          subtitle: Text('6 ชั่วโมง • เข้าร่วมแล้ว'),
        ),
        const ListTile(
          leading: Icon(Icons.check_circle, color: Colors.green),
          title: Text('โครงการพี่รหัสพบน้องรหัส'),
          subtitle: Text('9 ชั่วโมง • เข้าร่วมแล้ว'),
        ),
      ],
    );
  }
}

// =========================================================
// 06: ค้นหาคำถามที่พบบ่อย (FAQ) และส่งคำถามถึงรุ่นพี่/อาจารย์
// =========================================================
class FaqSupportPage extends StatelessWidget {
  const FaqSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: 'ค้นหาคำถามที่พบบ่อย...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 16),
        const ExpansionTile(
          title: Text('ถ้าลงทะเบียนเรียนไม่ทันต้องทำอย่างไร?'),
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('สามารถยื่นคำร้องขอลงทะเบียนล่าช้าได้ที่ระบบสำนักทะเบียนภายใน 7 วันแรกของการเปิดเทอมครับ'),
            ),
          ],
        ),
        const ExpansionTile(
          title: Text('ติดต่ออาจารย์ที่ปรึกษาได้ช่องทางไหน?'),
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('สามารถส่งข้อความผ่านฟอร์มด้านล่าง หรือเข้าพบได้ที่ห้องพักอาจารย์ชั้น 3 ตามเวลา Office Hour'),
            ),
          ],
        ),
        const Divider(height: 32),
        const Text('ส่งคำถามถึงรุ่นพี่ / อาจารย์ที่ปรึกษา', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'พิมพ์คำถามของคุณที่นี่...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          icon: const Icon(Icons.send),
          label: const Text('ส่งคำถาม'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('ส่งคำถามถึงอาจารย์ที่ปรึกษาเรียบร้อยแล้ว')),
            );
          },
        ),
      ],
    );
  }
}