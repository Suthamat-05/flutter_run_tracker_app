import 'package:flutter_run_tracker_app/views/show_all_run_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//-----------------------------------------------------------------------
void main() async {
  //-------- ตั้งค่าการเข้าใช้งาน Supabase --------------------
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://qawacxtidnslpgrmdorq.supabase.co',
    publishableKey: 'sb_publishable_MzctGJdIvyrh43GUExpl4g_KQseiwbi',
  );
  //-----------------------------------------------------

  runApp(
    FlutterRunTrackerApp(),
  );
}

//------------------------------------------------------------------------
class FlutterRunTrackerApp extends StatefulWidget {
  const FlutterRunTrackerApp({super.key});

  @override
  State<FlutterRunTrackerApp> createState() => _FlutterRunTrackerAppState();
}

class _FlutterRunTrackerAppState extends State<FlutterRunTrackerApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ShowAllRunUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}