import 'package:flutter/material.dart';
import 'post_model.dart';
import 'post_widget.dart';
import 'chat_screen.dart';
import 'feed_screen.dart'; // <-- IMPORT THE FEED SCREEN
import 'notification_screen.dart'; // <-- IMPORT THE NOTIFICATION SCREEN

// The main entry point of the application
void main() {
  runApp(const MyApp());
}

// The root widget of your application, responsible for the theme
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  // Helper method to allow child widgets to change the theme
  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Social App',

      // --- Light Theme ---
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1.0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
              color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),

      // --- Dark Theme (Black and Grey) ---
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          elevation: 1.0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
              color: Colors.yellow, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.yellow,
            brightness: Brightness.dark,
            background: const Color(0xFF121212)),
      ),

      themeMode: _themeMode,
      home: const MyHomePage(title: 'My Social Feed'),
    );
  }
}

// The main screen of your app that holds the bottom navigation
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// The state for your main screen, containing the data and UI logic
class _MyHomePageState extends State<MyHomePage> {
  // --- STATE MANAGEMENT FOR BOTTOM NAVIGATION ---
  int _selectedIndex = 0; // 0: Feed, 1: Chat, 2: Notifications

  // Sample data for our social media feed
  final List<Post> posts = [
    Post(
      username: 'Aquino, Glen Andy S.',
      userImageUrl: 'https://image2url.com/r2/default/images/1771910296175-5961fb11-1292-4ad4-af68-64284466152b.jpg',
      postVideoUrl:
      'https://assets.mixkit.co/videos/preview/mixkit-waves-in-the-water-1164-large.mp4',
      caption: 'Together With All My Friends and GF #Daranakfalls #TanayRizal',
      timestamp: '30m ago',
      postType: PostType.video,
    ),
    Post(
      username: 'Jhane Fernandez',
      userImageUrl: 'https://image2url.com/r2/default/images/1771910363275-abcfa27a-bd6f-4e4a-9ae2-c666d15ce3a7.jpg',
      postImageUrl: 'https://image2url.com/r2/default/images/1771910389482-f4805130-15e8-4382-8c3d-19d10811aa75.jpg',
      caption: 'Exploring the beautiful mountains today! #ZAMBLES',
      timestamp: '2h ago',
      postType: PostType.image,
    ),
    Post(
      username: 'Jairo Benjamin Manal',
      userImageUrl: 'https://image2url.com/r2/default/images/1771910430672-a9b7c828-1250-4588-925c-f626511180f8.jpg',
      postImageUrl: 'https://image2url.com/r2/default/images/1771910523351-27944995-14a6-463c-9faf-bac5bcca91d4.jpg',
      caption: 'Dingalan More Rides to Come #SIBAKABOSS #DINGALAN.',
      timestamp: '5h ago',
      postType: PostType.image,
    ),
    Post(
      username: 'Jasper Batilo',
      userImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnm80S92IIw3osn89d9p78sPv8i8iz5tf6uQ&s',
      postImageUrl: 'https://image2url.com/r2/default/images/1771910634378-75cc552b-22f6-4c8b-afe8-6b51e0df4562.jpg',
      caption: 'Best brunch ever! 🥑',
      timestamp: '1d ago',
      postType: PostType.image,
    ),
    Post(
      username: 'Nature Explorer',
      userImageUrl: 'https://picsum.photos/id/1012/100/100',
      postVideoUrl:
      'https://player.vimeo.com/external/449646452.hd.mp4?s=f275a5f1a58920155a59379895c276b4a7d65620&profile_id=174&oauth2_token_id=57447761',
      caption: 'Amazing waterfall! Nature is incredible. #video #nature',
      timestamp: '1d ago',
      postType: PostType.video,
    ),
  ];

  // List of the screens to show based on the selected index
  late final List<Widget> _widgetOptions;

  // List of titles for the AppBar
  static const List<String> _appBarTitles = [
    'My Social Feed',
    'Direct Messages',
    'Notifications',
  ];

  @override
  void initState() {
    super.initState();
    // Initialize the list of screens
    _widgetOptions = <Widget>[
      FeedScreen(posts: posts), // Index 0
      const ChatScreen(), // Index 1
      const NotificationScreen(), // Index 2
    ];
  }

  // --- Function to handle bottom navigation bar taps ---
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        // Title now updates based on the selected tab
        title: Text(_appBarTitles[_selectedIndex]),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              final newTheme = isDarkMode ? ThemeMode.light : ThemeMode.dark;
              MyApp.of(context).changeTheme(newTheme);
            },
          )
        ],
      ),
      // The body now shows the currently selected screen from the list
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      // --- The Bottom Navigation Bar ---
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Feed',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
          ),
        ],
        currentIndex: _selectedIndex, // The currently active tab
        onTap: _onItemTapped, // The function to call when a tab is tapped
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: false, // Hides labels for inactive tabs
      ),
    );
  }
}
