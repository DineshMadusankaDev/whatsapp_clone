import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'status_screen.dart';
import 'calls_screen.dart';
import 'widgets/chat_bubble.dart'; // Import the ChatBubble widget

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WhatsApp Clone',
      theme: ThemeData(
        primaryColor: const Color(0xFF075E54),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF075E54),
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFF25D366),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("WhatsApp"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "CHATS"),
            Tab(text: "STATUS"),
            Tab(text: "CALLS"),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: const [
          ChatList(), // 0: Chats
          StatusScreen(), // 1: Status
          CallsScreen(), // 2: Calls
        ],
      ),

      // FAB updates dynamically depending on tab
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_tabController.index == 0) {
            // Chat tab → open new chat (or navigate to ChatScreen)
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            );
          } else if (_tabController.index == 1) {
            // Status tab → camera
            print("Open Status Camera");
          } else {
            // Calls tab → new call
            print("Add new Call");
          }
        },
        backgroundColor: const Color(0xFF25D366),
        child: Icon(
          _tabController.index == 0
              ? Icons.message
              : _tabController.index == 1
              ? Icons.camera_alt
              : Icons.add_call,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class ChatList extends StatelessWidget {
  const ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chatData = [
      {"name": "Amma", "message": "ගෙදර එද්දි පාන් ගේන්න", "time": "10:30 AM"},
      {
        "name": "Nimal (School)",
        "message": "හෙට Class තියෙනවද?",
        "time": "09:45 AM",
      },
      {
        "name": "Office Group",
        "message": "Meeting starts in 10 mins",
        "time": "08:15 AM",
      },
      {"name": "Kasun", "message": "මචං අර සල්ලි දැම්මා", "time": "Yesterday"},
      {
        "name": "Dialog",
        "message": "Your data balance is low",
        "time": "Yesterday",
      },
      {"name": "Saman", "message": "කොහෙද ඉන්නේ?", "time": "Yesterday"},
      {
        "name": "Tech News",
        "message": "Flutter 4.0 released!",
        "time": "Sunday",
      },
      {"name": "Kamal", "message": "Call me back", "time": "Sunday"},
    ];

    return ListView.builder(
      itemCount: chatData.length,
      itemBuilder: (context, index) {
        final chat = chatData[index];
        return Column(
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey[300],
                child: const Icon(Icons.person, color: Colors.white),
              ),
              title: Text(
                chat['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                chat['message']!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Text(
                chat['time']!,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => ChatScreen(name: chat['name']!),
                  ),
                );
              },
            ),
            const Divider(height: 1, indent: 70),
          ],
        );
      },
    );
  }
}
