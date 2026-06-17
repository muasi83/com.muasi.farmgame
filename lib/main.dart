import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:convert';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

const String geminiApiKey = 'AIzaSyDU2ZCFPfMr-ZL19yYaA3KSz5nPmQQpxeg';

void main() {
  runApp(FarmerGameApp());
}

class Translation {
  final String lang;
  Translation(this.lang);

  String get(String key) {
    final map = {
      'appTitle': {'ar': 'مرحبا بك في لعبة المزرعة', 'en': 'Welcome to Farm Game'},
      'farm': {'ar': '🚜 المزرعة', 'en': '🚜 Farm'},
      'market': {'ar': '🏪 السوبر ماركت', 'en': '🏪 Market'},
      'shop': {'ar': '🛒 المتجر', 'en': '🛒 Shop'},
      'settings': {'ar': '⚙️ الإعدادات', 'en': '⚙️ Settings'},
      'timer': {'ar': '⏱️ المؤقت', 'en': '⏱️ Timer'},
      'timerOn': {'ar': '✅ المؤقت مفعل', 'en': '✅ Timer ON'},
      'timerOff': {'ar': '❌ المؤقت معطل', 'en': '❌ Timer OFF'},
      'timerEnabled': {'ar': 'تفعيل المؤقت', 'en': 'Enable Timer'},
      'instantGrow': {'ar': '🌱 نمو فوري (بدون مؤقت)', 'en': '🌱 Instant Grow (No Timer)'},
      'basket': {'ar': '🧺 السلة', 'en': '🧺 Basket'},
      'emptyBasket': {'ar': 'السلة فارغة', 'en': 'Basket is empty'},
      'money': {'ar': '💰 النقود', 'en': '💰 Money'},
      'goMarket': {'ar': '🚚 اذهب إلى السوبر ماركت', 'en': '🚚 Go to Market'},
      'sellAll': {'ar': '💵 بيع الكل', 'en': '💵 Sell All'},
      'total': {'ar': 'الإجمالي:', 'en': 'Total:'},
      'bill': {'ar': '🏪 فاتورة البيع', 'en': '🏪 Sales Bill'},
      'backFarm': {'ar': '↩️ العودة للمزرعة', 'en': '↩️ Back to Farm'},
      'buySeeds': {'ar': '🛒 اشتري بذور محاصيل!', 'en': '🛒 Buy Crop Seeds!'},
      'buy': {'ar': 'شراء', 'en': 'Buy'},
      'sellPrice': {'ar': 'سعر البيع', 'en': 'Sell Price'},
      'selectCrops': {'ar': '⚙️ اختر المحاصيل التي تريدها', 'en': '⚙️ Select crops you want'},
      'currency': {'ar': 'العملة الحالية', 'en': 'Current Currency'},
      'sar': {'ar': 'الريال السعودي 🇸🇦', 'en': 'Saudi Riyal 🇸🇦'},
      'usd': {'ar': 'الدولار الأمريكي 🇺🇸', 'en': 'US Dollar 🇺🇸'},
      'switchLang': {'ar': 'تغيير اللغة', 'en': 'Change Language'},
      'langNow': {'ar': 'اللغة الحالية', 'en': 'Current Language'},
      'arabic': {'ar': 'العربية 🇸🇦', 'en': 'Arabic 🇸🇦'},
      'english': {'ar': 'الإنجليزية 🇺🇸', 'en': 'English 🇺🇸'},
      'seeds': {'ar': 'بذور', 'en': 'Seeds'},
      'water': {'ar': 'ماء', 'en': 'Water'},
      'plantingMode': {'ar': '🌱 وضع الزراعة', 'en': '🌱 Planting Mode'},
      'wateringMode': {'ar': '🚿 وضع الري', 'en': '🚿 Watering Mode'},
      'fruits': {'ar': 'فواكه', 'en': 'Fruits'},
      'vegetables': {'ar': 'خضراوات', 'en': 'Vegetables'},
      'cancel': {'ar': 'إلغاء', 'en': 'Cancel'},
      'timerSettings': {'ar': '⏱️ إعدادات مؤقت الزراعة', 'en': '⏱️ Planting Timer Settings'},
      'timerDesc': {'ar': 'اختر مدة نمو المحاصيل', 'en': 'Choose crop growth duration'},
      'minutes': {'ar': 'دقيقة', 'en': 'minutes'},
      'seconds': {'ar': 'ثانية', 'en': 'seconds'},
      'growing': {'ar': 'ينمو...', 'en': 'Growing...'},
      'ready': {'ar': 'جاهز للحصاد!', 'en': 'Ready to harvest!'},
      'tomato': {'ar': 'طماطم', 'en': 'Tomato'},
      'cucumber': {'ar': 'خيار', 'en': 'Cucumber'},
      'carrot': {'ar': 'جزر', 'en': 'Carrot'},
      'apple': {'ar': 'تفاح', 'en': 'Apple'},
      'banana': {'ar': 'موز', 'en': 'Banana'},
      'strawberry': {'ar': 'فراولة', 'en': 'Strawberry'},
      'grapes': {'ar': 'عنب', 'en': 'Grapes'},
      'watermelon': {'ar': 'بطيخ', 'en': 'Watermelon'},
      'lettuce': {'ar': 'خس', 'en': 'Lettuce'},
      'orange': {'ar': 'برتقال', 'en': 'Orange'},
      'pineapple': {'ar': 'أناناس', 'en': 'Pineapple'},
      'mango': {'ar': 'مانجو', 'en': 'Mango'},
      'peach': {'ar': 'خوخ', 'en': 'Peach'},
      'pear': {'ar': 'إجاص', 'en': 'Pear'},
      'cherry': {'ar': 'كرز', 'en': 'Cherry'},
      'lemon': {'ar': 'ليمون', 'en': 'Lemon'},
      'coconut': {'ar': 'جوز هند', 'en': 'Coconut'},
      'kiwi': {'ar': 'كيوي', 'en': 'Kiwi'},
      'avocado': {'ar': 'أفوكادو', 'en': 'Avocado'},
      'onion': {'ar': 'بصل', 'en': 'Onion'},
      'garlic': {'ar': 'ثوم', 'en': 'Garlic'},
      'potato': {'ar': 'بطاطس', 'en': 'Potato'},
      'sweetpotato': {'ar': 'بطاطا حلوة', 'en': 'Sweet Potato'},
      'eggplant': {'ar': 'باذنجان', 'en': 'Eggplant'},
      'pumpkin': {'ar': 'يقطين', 'en': 'Pumpkin'},
      'broccoli': {'ar': 'بروكلي', 'en': 'Broccoli'},
      'pepper': {'ar': 'فلفل', 'en': 'Pepper'},
      'corn': {'ar': 'ذرة', 'en': 'Corn'},
      'peas': {'ar': 'بازلاء', 'en': 'Peas'},
      'mushroom': {'ar': 'فطر', 'en': 'Mushroom'},
      'olive': {'ar': 'زيتون', 'en': 'Olive'},
      'ginger': {'ar': 'زنجبيل', 'en': 'Ginger'},
      'nopal': {'ar': 'صبار', 'en': 'Nopal'},
      'flower': {'ar': 'زهرة', 'en': 'Flower'},
      'rose': {'ar': 'وردة', 'en': 'Rose'},
      'greenapple': {'ar': 'تفاح أخضر', 'en': 'Green Apple'},
      'blueberry': {'ar': 'توت بري', 'en': 'Blueberry'},
      'theme': {'ar': '🎨 المظهر', 'en': '🎨 Theme'},
      'darkMode': {'ar': 'داكن', 'en': 'Dark'},
      'lightMode': {'ar': 'فاتح', 'en': 'Light'},
      'systemMode': {'ar': 'حسب الجهاز', 'en': 'System'},
      'play': {'ar': '🎮 ابدأ اللعبة', 'en': '🎮 Start Game'},
      'welcome': {'ar': 'مرحبا بك في لعبة المزرعة', 'en': 'Welcome to Farm Game'},
      'splashSubtitle': {'ar': 'ازرع، اسقِ، واحصد محاصيلك', 'en': 'Plant, water, and harvest your crops'},
      'assistant': {'ar': 'المساعد بورت', 'en': 'Assistant Bort'},
      'askMe': {'ar': 'اسألني...', 'en': 'Ask me...'},
      'typeHere': {'ar': 'اكتب هنا...', 'en': 'Type here...'},
      'addLanguage': {'ar': 'أضف لغتك', 'en': 'Add your language'},
    };
    return map[key]?[lang] ?? map[key]?['en'] ?? key;
  }
}

class SeedType {
  final String emoji;
  final String seedEmoji;
  final String key;
  final String category;
  final int buyPrice;
  final int sellPrice;
  int inventory;
  bool enabled;

  SeedType({
    required this.emoji,
    String? seedEmoji,
    required this.key,
    required this.category,
    required this.buyPrice,
    required this.sellPrice,
    this.inventory = 0,
    this.enabled = true,
  }) : seedEmoji = seedEmoji ?? '\u{1F331}';
}

class _ChatMessage {
  final String text;
  final bool isUser;
  _ChatMessage(this.text, this.isUser);
}

class PlantedItem {
  final SeedType type;
  final double x;
  final double y;
  bool watered;
  bool growing;
  int remainingSeconds;

  PlantedItem({
    required this.type,
    required this.x,
    required this.y,
    this.watered = false,
    this.growing = false,
    this.remainingSeconds = 0,
  });
}

enum GameScreen { farm, market, shop, settings, timer }
enum GameMode { normal, planting, watering }

class FarmerGameApp extends StatefulWidget {
  const FarmerGameApp({super.key});

  @override
  _FarmerGameAppState createState() => _FarmerGameAppState();
}

class _FarmerGameAppState extends State<FarmerGameApp> {
  String lang = 'en';
  String currency = 'SAR';
  ThemeMode themeMode = ThemeMode.light;
  bool _showSplash = true;
  late Translation _t;

  void toggleLang() => setState(() {
    lang = lang == 'ar' ? 'en' : 'ar';
    _t = Translation(lang);
  });
  void toggleCurrency() => setState(() => currency = currency == 'SAR' ? 'USD' : 'SAR');
  void toggleTheme() => setState(() {
    themeMode = themeMode == ThemeMode.light
        ? ThemeMode.dark
        : themeMode == ThemeMode.dark ? ThemeMode.system : ThemeMode.light;
  });

  @override
  void initState() {
    super.initState();
    _t = Translation(lang);
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('farmerGame_v11');
    if (saved != null) {
      final data = jsonDecode(saved) as Map<String, dynamic>;
      if (data['lang'] != null) {
        lang = data['lang'] as String;
        _t = Translation(lang);
      }
      if (data['themeMode'] == 'dark') {
        themeMode = ThemeMode.dark;
      } else if (data['themeMode'] == 'system') {
        themeMode = ThemeMode.system;
      }
    }
    if (prefs.getBool('farmgame_has_played') == true) _showSplash = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Color(0xFFFFF8E1),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green[800],
          foregroundColor: Colors.white,
        ),
        colorScheme: ColorScheme.light(
          primary: Colors.green[800]!,
          secondary: Colors.orange,
          surface: Colors.white,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF121212),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1B5E20),
          foregroundColor: Colors.white,
        ),
        colorScheme: ColorScheme.dark(
          primary: Colors.green[700]!,
          secondary: Colors.orange,
          surface: Color(0xFF1E1E1E),
        ),
      ),
      home: Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: _showSplash
            ? _buildSplashScreen()
            : FarmerGame(
                lang: lang,
                currency: currency,
                themeMode: themeMode,
                onToggleLang: toggleLang,
                onToggleCurrency: toggleCurrency,
                onToggleTheme: toggleTheme,
                onFactoryReset: () {
                  setState(() {
                    _showSplash = true;
                    lang = 'en';
                    _t = Translation('en');
                  });
                  _loadTheme();
                },
              ),
      ),
    );
  }

  Widget _buildSplashScreen() {
    final isDark = themeMode == ThemeMode.dark;
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [Colors.green[900]!, Colors.green[800]!, Colors.green[700]!]
                : [Colors.green[800]!, Colors.green[600]!, Colors.green[400]!],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Spacer(flex: 2),
              Text('🚜', style: TextStyle(fontSize: 64)),
              SizedBox(height: 16),
              Text(
                _t.get('welcome'),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                _t.get('splashSubtitle'),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              Spacer(flex: 1),
              Text(
                _t.get('addLanguage'),
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              SizedBox(height: 8),
              GestureDetector(
                onTap: toggleLang,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(lang == 'ar' ? '🇸🇦' : '🇺🇸', style: TextStyle(fontSize: 22)),
                      SizedBox(width: 8),
                      Text(
                        lang == 'ar' ? _t.get('arabic') : _t.get('english'),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.swap_horiz, color: Colors.white.withValues(alpha: 0.7), size: 20),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32),
              GestureDetector(
                onTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('farmgame_has_played', true);
                  setState(() => _showSplash = false);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    _t.get('play'),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// Floating / Dynamic Joystick Widget
// ============================================

class FloatingJoystick extends StatefulWidget {
  final Function(Offset) onDirectionChanged;
  final double size;
  final Color baseColor;
  final Color stickColor;

  const FloatingJoystick({
    super.key,
    required this.onDirectionChanged,
    this.size = 100,
    this.baseColor = const Color(0x88000000),
    this.stickColor = const Color(0xCCFFFFFF),
  });

  @override
  _FloatingJoystickState createState() => _FloatingJoystickState();
}

class _FloatingJoystickState extends State<FloatingJoystick> {
  Offset _stickOffset = Offset.zero;
  bool _isDragging = false;
  final double _stickSize = 40;

  void _onPanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final radius = widget.size / 2;

    setState(() {
      _stickOffset += details.delta;

      // Clamp stick position within base circle
      final distance = _stickOffset.distance;
      final maxDistance = radius - _stickSize / 2;

      if (distance > maxDistance) {
        final angle = _stickOffset.direction;
        _stickOffset = Offset(
          cos(angle) * maxDistance,
          sin(angle) * maxDistance,
        );
      }
    });

    // Calculate normalized direction (-1 to 1)
    final normalizedX = (_stickOffset.dx / radius).clamp(-1.0, 1.0);
    final normalizedY = (_stickOffset.dy / radius).clamp(-1.0, 1.0);

    widget.onDirectionChanged(Offset(normalizedX, normalizedY));
  }

  void _onPanEnd(DragEndDetails details) {
    setState(() {
      _isDragging = false;
      _stickOffset = Offset.zero;
    });
    widget.onDirectionChanged(Offset.zero);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: _onPanStart,
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Base circle
            Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: widget.baseColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
            // Inner ring
            Container(
              width: widget.size * 0.6,
              height: widget.size * 0.6,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
            ),
            // Stick
            AnimatedContainer(
              duration: Duration(milliseconds: _isDragging ? 0 : 200),
              curve: Curves.elasticOut,
              transform: Matrix4.translationValues(
                _stickOffset.dx,
                _stickOffset.dy,
                0,
              ),
              child: Container(
                width: _stickSize,
                height: _stickSize,
                decoration: BoxDecoration(
                  color: widget.stickColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 6,
                      spreadRadius: 1,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: widget.baseColor.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                ),
              ),
            ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// Main Game Screen
// ============================================

class FarmerGame extends StatefulWidget {
  final String lang;
  final String currency;
  final ThemeMode themeMode;
  final VoidCallback onToggleLang;
  final VoidCallback onToggleCurrency;
  final VoidCallback onToggleTheme;
  final VoidCallback onFactoryReset;

  const FarmerGame({
    super.key,
    required this.lang,
    required this.currency,
    required this.themeMode,
    required this.onToggleLang,
    required this.onToggleCurrency,
    required this.onToggleTheme,
    required this.onFactoryReset,
  });

  @override
  _FarmerGameState createState() => _FarmerGameState();
}

class _FarmerGameState extends State<FarmerGame> {
  late Translation t;
  String lang = '';
  String currency = 'SAR';
  int money = 100;
  double farmerX = 120;
  double farmerY = 100;
  String farmerEmoji = '\u{1F468}\u{200D}\u{1F33E}';
  bool timerEnabled = true;
  bool useJoystick = false;
  bool showAssistant = true;
  bool showPlantedInfo = true;
  int timerSeconds = 0, timerMinutes = 0, timerHours = 0, timerDays = 0;
  int timerWeeks = 0, timerMonths = 0, timerYears = 0;
  int _tempTimerSeconds = 0, _tempTimerMinutes = 0, _tempTimerHours = 0, _tempTimerDays = 0;
  int _tempTimerWeeks = 0, _tempTimerMonths = 0, _tempTimerYears = 0;
  final _secondsController = TextEditingController(text: '0');
  final _minutesController = TextEditingController(text: '0');
  final _hoursController = TextEditingController(text: '0');
  final _daysController = TextEditingController(text: '0');
  final _weeksController = TextEditingController(text: '0');
  final _monthsController = TextEditingController(text: '0');
  final _yearsController = TextEditingController(text: '0');
  final List<SeedType> seedTypes = [
    SeedType(emoji: '\u{1F345}', key: 'tomato', category: 'vegetables', buyPrice: 5, sellPrice: 12),
    SeedType(emoji: '\u{1F952}', key: 'cucumber', category: 'vegetables', buyPrice: 7, sellPrice: 18),
    SeedType(emoji: '\u{1F955}', key: 'carrot', category: 'vegetables', buyPrice: 6, sellPrice: 15),
    SeedType(emoji: '\u{1F34E}', key: 'apple', category: 'fruits', buyPrice: 10, sellPrice: 25),
    SeedType(emoji: '\u{1F34C}', key: 'banana', category: 'fruits', buyPrice: 8, sellPrice: 20),
    SeedType(emoji: '\u{1F353}', key: 'strawberry', category: 'fruits', buyPrice: 12, sellPrice: 30),
    SeedType(emoji: '\u{1F347}', key: 'grapes', category: 'fruits', buyPrice: 9, sellPrice: 22),
    SeedType(emoji: '\u{1F349}', key: 'watermelon', category: 'fruits', buyPrice: 15, sellPrice: 40),
    SeedType(emoji: '\u{1F96C}', key: 'lettuce', category: 'vegetables', buyPrice: 4, sellPrice: 10),
    SeedType(emoji: '\u{1F34A}', key: 'orange', category: 'fruits', buyPrice: 10, sellPrice: 25),
    SeedType(emoji: '\u{1F34D}', key: 'pineapple', category: 'fruits', buyPrice: 20, sellPrice: 50),
    SeedType(emoji: '\u{1F96D}', key: 'mango', category: 'fruits', buyPrice: 14, sellPrice: 35),
    SeedType(emoji: '\u{1F351}', key: 'peach', category: 'fruits', buyPrice: 11, sellPrice: 28),
    SeedType(emoji: '\u{1F350}', key: 'pear', category: 'fruits', buyPrice: 10, sellPrice: 25),
    SeedType(emoji: '\u{1F352}', key: 'cherry', category: 'fruits', buyPrice: 16, sellPrice: 42),
    SeedType(emoji: '\u{1F34B}', key: 'lemon', category: 'fruits', buyPrice: 8, sellPrice: 20),
    SeedType(emoji: '\u{1F965}', key: 'coconut', category: 'fruits', buyPrice: 18, sellPrice: 45),
    SeedType(emoji: '\u{1F95D}', key: 'kiwi', category: 'fruits', buyPrice: 13, sellPrice: 33),
    SeedType(emoji: '\u{1F951}', key: 'avocado', category: 'fruits', buyPrice: 20, sellPrice: 50),
    SeedType(emoji: '\u{1F9C5}', key: 'onion', category: 'vegetables', buyPrice: 5, sellPrice: 13),
    SeedType(emoji: '\u{1F9C4}', key: 'garlic', category: 'vegetables', buyPrice: 6, sellPrice: 15),
    SeedType(emoji: '\u{1F954}', key: 'potato', category: 'vegetables', buyPrice: 7, sellPrice: 18),
    SeedType(emoji: '\u{1F360}', key: 'sweetpotato', category: 'vegetables', buyPrice: 8, sellPrice: 20),
    SeedType(emoji: '\u{1F346}', key: 'eggplant', category: 'vegetables', buyPrice: 9, sellPrice: 22),
    SeedType(emoji: '\u{1F383}', key: 'pumpkin', category: 'vegetables', buyPrice: 12, sellPrice: 30),
    SeedType(emoji: '\u{1F966}', key: 'broccoli', category: 'vegetables', buyPrice: 8, sellPrice: 20),
    SeedType(emoji: '\u{1FAD1}', key: 'pepper', category: 'vegetables', buyPrice: 6, sellPrice: 15),
    SeedType(emoji: '\u{1F33D}', key: 'corn', category: 'vegetables', buyPrice: 5, sellPrice: 12),
    SeedType(emoji: '\u{1FADB}', key: 'peas', category: 'vegetables', buyPrice: 4, sellPrice: 10),
    SeedType(emoji: '\u{1F344}', key: 'mushroom', category: 'vegetables', buyPrice: 10, sellPrice: 25),
    SeedType(emoji: '\u{1FAD2}', key: 'olive', category: 'fruits', buyPrice: 7, sellPrice: 18),
    SeedType(emoji: '\u{1FADA}', key: 'ginger', category: 'vegetables', buyPrice: 10, sellPrice: 25),
    SeedType(emoji: '\u{1F335}', key: 'nopal', category: 'vegetables', buyPrice: 8, sellPrice: 20),
    SeedType(emoji: '\u{1F33C}', key: 'flower', category: 'fruits', buyPrice: 3, sellPrice: 8),
    SeedType(emoji: '\u{1F339}', key: 'rose', category: 'fruits', buyPrice: 5, sellPrice: 14),
    SeedType(emoji: '\u{1F34F}', key: 'greenapple', category: 'fruits', buyPrice: 10, sellPrice: 25),
    SeedType(emoji: '\u{1FAD0}', key: 'blueberry', category: 'fruits', buyPrice: 12, sellPrice: 30),
  ];
  final List<PlantedItem> plantedItems = [];
  Map<String, int> basket = {};
  GameScreen currentScreen = GameScreen.farm;
  GameMode gameMode = GameMode.normal;
  SeedType? selectedSeed;
  Timer? _timer;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _assistantInput = TextEditingController();
  final List<_ChatMessage> _assistantMessages = [];
  final double gameWidth = 300;
  final double gameHeight = 300;
  @override
  void initState() {
    super.initState();
    lang = widget.lang;
    currency = widget.currency;
    t = Translation(lang);
    _loadGame();
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (timerEnabled && plantedItems.any((p) => p.growing)) {
        bool changed = false;
        for (var item in plantedItems) {
          if (item.growing) {
            item.remainingSeconds--;
            if (item.remainingSeconds <= 0) {
              item.growing = false;
              item.watered = true;
              item.remainingSeconds = 0;
              changed = true;
            }
          }
        }
        if (changed && mounted) {
          setState(() {});
          _saveGame();
        }
      }
    });
  }

  @override
  void didUpdateWidget(FarmerGame oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.lang != lang) {
      lang = widget.lang;
      t = Translation(lang);
    }
    if (widget.currency != currency) {
      currency = widget.currency;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    _assistantInput.dispose();
    _secondsController.dispose();
    _minutesController.dispose();
    _hoursController.dispose();
    _daysController.dispose();
    _weeksController.dispose();
    _monthsController.dispose();
    _yearsController.dispose();
    super.dispose();
  }

  String formatMoney(int amount) {
    if (currency == 'SAR') return '$amount SAR';
    final usd = (amount / 3.75).toStringAsFixed(2);
    return '\$$usd';
  }

  int _calculateSellTotal() {
    int total = 0;
    final seedMap = {for (var s in seedTypes) s.key: s};
    for (var entry in basket.entries) {
      if (entry.value > 0) {
        final seed = seedMap[entry.key];
        if (seed != null) total += seed.sellPrice * entry.value;
      }
    }
    return total;
  }

  void _sell() {
    int total = _calculateSellTotal();
    if (total > 0) {
      setState(() {
        money += total;
        for (var key in basket.keys) {
          basket[key] = 0;
        }
      });
      _saveGame();
    }
  }

  void _harvestPlant(PlantedItem item) {
    basket[item.type.key] = (basket[item.type.key] ?? 0) + 1;
    plantedItems.remove(item);
  }

  void _onFieldTap(Offset position) {
    // Check harvest
    for (var item in plantedItems) {
      if (item.watered) {
        final dx = position.dx - item.x;
        final dy = position.dy - item.y;
        if (dx.abs() < 25 && dy.abs() < 25) {
          setState(() => _harvestPlant(item));
          _saveGame();
          return;
        }
      }
    }
    // Watering mode
    if (gameMode == GameMode.watering) {
      for (var item in plantedItems) {
        if (!item.watered && !item.growing) {
          final dx = position.dx - item.x;
          final dy = position.dy - item.y;
          if (dx.abs() < 25 && dy.abs() < 25) {
            setState(() {
              item.watered = true;
              if (timerEnabled) {
                item.growing = true;
                item.remainingSeconds = getTotalTimerSeconds();
              }
            });
            _saveGame();
            return;
          }
        }
      }
      return;
    }
    // Planting mode
    if (gameMode == GameMode.planting && selectedSeed != null && selectedSeed!.inventory > 0) {
      setState(() {
        plantedItems.add(PlantedItem(
          type: selectedSeed!,
          x: position.dx.clamp(5, gameWidth - 5),
          y: position.dy.clamp(5, gameHeight - 5),
        ));
        selectedSeed!.inventory--;
      });
      _saveGame();
    }
  }

  void _move(double dx, double dy) {
    PlantedItem? toHarvest;
    if (gameMode == GameMode.normal) {
      final cx = farmerX + 15;
      final cy = farmerY + 15;
      for (var item in plantedItems) {
        if (item.watered) {
          final ddx = cx - item.x;
          final ddy = cy - item.y;
          if (ddx.abs() < 25 && ddy.abs() < 25) {
            toHarvest = item;
            break;
          }
        }
      }
    }
    setState(() {
      farmerX = (farmerX + dx).clamp(0, gameWidth - 30);
      farmerY = (farmerY + dy).clamp(0, gameHeight - 30);
      if (toHarvest != null) {
        basket[toHarvest.type.key] = (basket[toHarvest.type.key] ?? 0) + 1;
        plantedItems.remove(toHarvest);
      }
    });
    if (toHarvest != null) _saveGame();
  }

  void _toggleCropEnabled(SeedType seed) {
    setState(() => seed.enabled = !seed.enabled);
    _saveGame();
  }

  int getTotalTimerSeconds() => _getCommittedTotalSeconds();

  void _setValue(TextEditingController controller, int value, Function(int) onChanged) {
    controller.text = value.toString();
    onChanged(value);
  }

  Future<void> _loadGame() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('farmerGame_v11');
    if (saved == null) {
      seedTypes.firstWhere((s) => s.key == 'tomato').inventory = 3;
      seedTypes.firstWhere((s) => s.key == 'cucumber').inventory = 2;
      seedTypes.firstWhere((s) => s.key == 'apple').inventory = 2;
      seedTypes.firstWhere((s) => s.key == 'carrot').inventory = 2;
      seedTypes.firstWhere((s) => s.key == 'lemon').inventory = 1;
      money = 100;
      for (var s in seedTypes) {
        basket[s.key] = 0;
      }
      return;
    }
    try {
      final data = jsonDecode(saved) as Map<String, dynamic>;
      money = ((data['money'] as num?)?.toInt() ?? 100);
      currency = data['currency'] as String? ?? 'SAR';
      farmerX = (data['farmerX'] as num?)?.toDouble() ?? 120;
      farmerY = (data['farmerY'] as num?)?.toDouble() ?? 100;
      farmerEmoji = data['farmerEmoji'] as String? ?? '\u{1F468}\u{200D}\u{1F33E}';
      timerEnabled = data['timerEnabled'] as bool? ?? true;
      useJoystick = data['useJoystick'] as bool? ?? false;
      showAssistant = data['showAssistant'] as bool? ?? true;
      showPlantedInfo = data['showPlantedInfo'] as bool? ?? true;
      timerSeconds = data['timerSeconds'] as int? ?? 0;
      timerMinutes = data['timerMinutes'] as int? ?? 0;
      timerHours = data['timerHours'] as int? ?? 0;
      timerDays = data['timerDays'] as int? ?? 0;
      timerWeeks = data['timerWeeks'] as int? ?? 0;
      timerMonths = data['timerMonths'] as int? ?? 0;
      timerYears = data['timerYears'] as int? ?? 0;
      _tempTimerSeconds = timerSeconds;
      _tempTimerMinutes = timerMinutes;
      _tempTimerHours = timerHours;
      _tempTimerDays = timerDays;
      _tempTimerWeeks = timerWeeks;
      _tempTimerMonths = timerMonths;
      _tempTimerYears = timerYears;
      _secondsController.text = timerSeconds.toString();
      _minutesController.text = timerMinutes.toString();
      _hoursController.text = timerHours.toString();
      _daysController.text = timerDays.toString();
      _weeksController.text = timerWeeks.toString();
      _monthsController.text = timerMonths.toString();
      _yearsController.text = timerYears.toString();

      if (data['seeds'] != null) {
        for (var s in data['seeds'] as List) {
          try {
            final seed = seedTypes.firstWhere((st) => st.key == s['key']);
            seed.inventory = s['inventory'] as int? ?? 0;
            seed.enabled = s['enabled'] as bool? ?? true;
          } catch (_) {}
        }
      }
      if (data['planted'] != null) {
        for (var p in data['planted'] as List) {
          try {
            final seed = seedTypes.firstWhere((s) => s.key == p['key']);
            plantedItems.add(PlantedItem(
              type: seed,
              x: (p['x'] as num).toDouble(),
              y: (p['y'] as num).toDouble(),
              watered: p['watered'] as bool? ?? false,
              growing: p['growing'] as bool? ?? false,
              remainingSeconds: p['remainingSeconds'] as int? ?? 0,
            ));
          } catch (_) {}
        }
      }
      if (data['basket'] != null) {
        for (var b in data['basket'] as List) {
          basket[b['key'] as String] = b['count'] as int;
        }
      }
      if (!timerEnabled) {
        for (var item in plantedItems) {
          if (item.growing) {
            item.growing = false;
            item.watered = true;
          }
        }
      }
      for (var s in seedTypes) {
        basket.putIfAbsent(s.key, () => 0);
      }
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Future<void> _saveGame() async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'money': money,
      'currency': currency,
      'farmerX': farmerX,
      'farmerY': farmerY,
      'farmerEmoji': farmerEmoji,
      'timerEnabled': timerEnabled,
      'useJoystick': useJoystick,
      'showAssistant': showAssistant,
      'showPlantedInfo': showPlantedInfo,
      'timerSeconds': timerSeconds,
      'timerMinutes': timerMinutes,
      'timerHours': timerHours,
      'timerDays': timerDays,
      'timerWeeks': timerWeeks,
      'timerMonths': timerMonths,
      'timerYears': timerYears,
      'seeds': seedTypes.map((s) => {
        'key': s.key,
        'inventory': s.inventory,
        'enabled': s.enabled,
      }).toList(),
      'planted': plantedItems.map((p) => {
        'key': p.type.key,
        'x': p.x,
        'y': p.y,
        'watered': p.watered,
        'growing': p.growing,
        'remainingSeconds': p.remainingSeconds,
      }).toList(),
      'basket': basket.entries.map((e) => {
        'key': e.key,
        'count': e.value,
      }).toList(),
      'lastSaveTime': DateTime.now().toIso8601String(),
    };
    await prefs.setString('farmerGame_v11', jsonEncode(data));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(farmerEmoji, style: TextStyle(fontSize: 24)),
            SizedBox(width: 8),
            Text(t.get('appTitle')),
          ],
        ),
        actions: [
          Text('${formatMoney(money)} \u{1F4B0}',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  children: [
                    if (currentScreen == GameScreen.farm) _buildFarmScreen(),
                    if (currentScreen == GameScreen.market) _buildMarketScreen(),
                    if (currentScreen == GameScreen.shop) _buildShopScreen(),
                    if (currentScreen == GameScreen.settings) _buildSettingsScreen(),
                    if (currentScreen == GameScreen.timer) _buildTimerScreen(),
                  ],
                ),
              ),
            ),
          ),
          _buildNavBar(),
        ],
      ),
    );
  }

  Widget _buildMarketScreen() {
    final seedMap = {for (var s in seedTypes) s.key: s};
    final items = basket.entries.where((e) => e.value > 0).toList();
    return Column(
      children: [
        Text(t.get('bill'), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        if (items.isEmpty)
          Card(child: Padding(padding: EdgeInsets.all(16), child: Text(t.get('emptyBasket')))),
        ...items.map((e) {
          final seed = seedMap[e.key];
          if (seed == null) return SizedBox.shrink();
          return Card(
            margin: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
            child: ListTile(
              leading: Text(seed.emoji, style: TextStyle(fontSize: 28)),
              title: Text(t.get(seed.key), style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${t.get('sellPrice')}: ${formatMoney(seed.sellPrice)} × ${e.value}'),
              trailing: Text(formatMoney(seed.sellPrice * e.value),
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
            ),
          );
        }),
        if (items.isNotEmpty) ...[
          SizedBox(height: 8),
          Text('${t.get('total')} ${formatMoney(_calculateSellTotal())}',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          ElevatedButton.icon(
            icon: Icon(Icons.attach_money),
            label: Text(t.get('sellAll')),
            onPressed: _sell,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          ),
        ],
        SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => currentScreen = GameScreen.farm),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
          ),
          child: Text(t.get('backFarm')),
        ),
      ],
    );
  }

  Widget _buildBasket() {
    final seedMap = {for (var s in seedTypes) s.key: s};
    final items = basket.entries.where((e) => e.value > 0).toList();
    return Card(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('🧺', style: TextStyle(fontSize: 20)),
                  SizedBox(width: 6),
                  Text('${t.get('basket')}: ${formatMoney(_calculateSellTotal())}',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                  Spacer(),
                  if (items.isNotEmpty)
                    TextButton(
                      child: Text(t.get('goMarket')),
                      onPressed: () => setState(() => currentScreen = GameScreen.market),
                    ),
                ],
              ),
              SizedBox(height: 4),
              ...items.map((e) {
                final seed = seedMap[e.key];
                if (seed == null) return SizedBox.shrink();
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 1),
                  child: Row(
                    children: [
                      Text(seed.emoji, style: TextStyle(fontSize: 18)),
                      SizedBox(width: 6),
                      Text(t.get(seed.key), style: TextStyle(fontSize: 13)),
                      Spacer(),
                      Text('×${e.value}', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
    );
  }

  Widget _buildModeIndicator() {
    if (gameMode == GameMode.normal) return SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.orange[900] : (gameMode == GameMode.planting ? Colors.green[100] : Colors.blue[100]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(gameMode == GameMode.planting ? '🌱' : '🚿', style: TextStyle(fontSize: 18)),
              SizedBox(width: 4),
              Text(
                gameMode == GameMode.planting ? t.get('plantingMode') : t.get('wateringMode'),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.orange : null,
                ),
              ),
            ],
          ),
          if (gameMode == GameMode.planting && selectedSeed != null)
            Text(
              t.get(selectedSeed!.key),
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlantedInfo() {
    final seedMap = {for (var s in seedTypes) s.key: s};
    final grouped = <String, int>{};
    for (var item in plantedItems) {
      grouped[item.type.key] = (grouped[item.type.key] ?? 0) + 1;
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('🌱', style: TextStyle(fontSize: 16)),
                SizedBox(width: 4),
                Text(
                  lang == 'ar' ? 'المزروعات' : 'Planted',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                SizedBox(width: 4),
                Text('(${plantedItems.length})',
                  style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                ),
              ],
            ),
            SizedBox(height: 4),
            ...grouped.entries.map((e) {
              final seed = seedMap[e.key];
              if (seed == null) return SizedBox.shrink();
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 1),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(seed.emoji, style: TextStyle(fontSize: 16)),
                    SizedBox(width: 4),
                    Text(t.get(seed.key), style: TextStyle(fontSize: 12)),
                    SizedBox(width: 4),
                    Text('×${e.value}', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSeedBox() {
    final available = seedTypes.where((s) => s.enabled && s.inventory > 0).toList();
    if (available.isEmpty) return SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(t.get('seeds'), style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        SizedBox(
          width: 330,
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 4,
            runSpacing: 4,
            children: available.map((s) {
              bool isSelected = selectedSeed == s;
              return GestureDetector(
                onTap: () => setState(() {
                  selectedSeed = s;
                  gameMode = GameMode.planting;
                }),
                child: Container(
                  width: 50,
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? (Theme.of(context).brightness == Brightness.dark ? Colors.orange[700] : Colors.green[200])
                        : (Theme.of(context).brightness == Brightness.dark ? Colors.orange[900] : Colors.grey[200]),
                    border: isSelected ? Border.all(
                      color: Theme.of(context).brightness == Brightness.dark ? Colors.orange : Colors.green, 
                      width: 2,
                    ) : null,
                  ),
                  child: Column(
                    children: [
                      Text(s.    seedEmoji, style: TextStyle(fontSize: 22)),
                      Text('×${s.inventory}', style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).brightness == Brightness.dark ? Colors.white : null,
                      )),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildWaterButton() {
    bool hasUnwatered = plantedItems.any((p) => !p.growing && !p.watered);
    return ElevatedButton.icon(
      icon: Icon(Icons.water_drop, size: 20),
      label: Text(t.get('water'), style: TextStyle(fontSize: 13)),
      onPressed: hasUnwatered
          ? () => setState(() {
              gameMode = GameMode.watering;
              selectedSeed = null;
            })
          : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: gameMode == GameMode.watering ? Colors.blue[300] : Colors.blue,
        minimumSize: Size(80, 36),
      ),
    );
  }

  Widget _buildFarmScreen() {
    return Column(
      children: [
        _buildBasket(),
        SizedBox(height: 4),
        _buildModeIndicator(),
        SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTapUp: (details) => _onFieldTap(details.localPosition),
              child: Container(
                width: gameWidth,
                height: gameHeight,
                decoration: BoxDecoration(
                  color: Color(0xFF8D6E63),
                  border: Border.all(color: Colors.brown[800]!, width: 3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    ...plantedItems.map((item) => Positioned(
                      left: item.x - 14,
                      top: item.y - 14,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item.watered ? item.type.emoji : (item.growing ? '💧' : item.type.    seedEmoji),
                            style: TextStyle(fontSize: item.watered ? 24 : 20),
                          ),
                          if (item.growing && timerEnabled)
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                _formatBigTime(item.remainingSeconds),
                                style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                        ],
                      ),
                    )),
                    Positioned(
                      left: farmerX,
                      top: farmerY,
                      child: Text(farmerEmoji, style: TextStyle(fontSize: 30)),
                    ),
                  ],
                ),
              ),
            ),
            if (plantedItems.isNotEmpty && showPlantedInfo) ...[
              SizedBox(width: 8),
              _buildPlantedInfo(),
            ],
          ],
        ),
        SizedBox(height: 6),
        if (gameMode != GameMode.normal)
          ElevatedButton.icon(
            icon: Icon(Icons.cancel, size: 16),
            label: Text(t.get('cancel'), style: TextStyle(fontSize: 12)),
            onPressed: () => setState(() {
              gameMode = GameMode.normal;
              selectedSeed = null;
            }),
            style: ElevatedButton.styleFrom(
              backgroundColor: gameMode == GameMode.watering ? Colors.blue[300] : Colors.red[300], 
              minimumSize: Size(100, 32),
            ),
          ),
        SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSeedBox(),
            SizedBox(width: 8),
            _buildWaterButton(),
          ],
        ),
        SizedBox(height: 8),
        if (!useJoystick)
          Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              children: [
                _buildBtn('⬆️', () => _move(0, -25)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildBtn('⬅️', () => _move(-25, 0)),
                    SizedBox(width: 40),
                    _buildBtn('➡️', () => _move(25, 0)),
                  ],
                ),
                _buildBtn('⬇️', () => _move(0, 25)),
              ],
            ),
          ),
        if (useJoystick)
          SizedBox(
            height: 140,
            child: FloatingJoystick(
              size: 120,
              onDirectionChanged: (direction) {
                if (direction.distance > 0.1) {
                  _move(direction.dx * 6, direction.dy * 6);
                }
              },
            ),
        ),
        if (showAssistant) _buildAssistantButton(),
      ],
    );
  }

  Widget _buildShopScreen() {
    return Column(
      children: [
        Text(t.get('buySeeds'), 
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        ...seedTypes.where((s) => s.enabled).map((seed) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
            child: ListTile(
              leading: Text(seed.    seedEmoji, style: TextStyle(fontSize: 28)),
              title: Text('${t.get(seed.key)} ${t.get('seeds')}', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${t.get('sellPrice')}: ${formatMoney(seed.sellPrice)}'),
              trailing: ElevatedButton(
                onPressed: money >= seed.buyPrice ? () {
                  setState(() {
                    money -= seed.buyPrice;
                    seed.inventory++;
                    _saveGame();
                  });
                } : null,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text('${t.get('buy')} ${formatMoney(seed.buyPrice)}'),
              ),
            ),
          );
        }),
        SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => currentScreen = GameScreen.farm),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
          ),
          child: Text(t.get('backFarm')),
        ),
      ],
    );
  }

  int _getTotalSeconds() {
    return _tempTimerSeconds +
        _tempTimerMinutes * 60 +
        _tempTimerHours * 3600 +
        _tempTimerDays * 86400 +
        _tempTimerWeeks * 604800 +
        (_tempTimerMonths * 2592000).toInt() +
        (_tempTimerYears * 31536000).toInt();
  }

  int _getCommittedTotalSeconds() {
    return timerSeconds +
        timerMinutes * 60 +
        timerHours * 3600 +
        timerDays * 86400 +
        timerWeeks * 604800 +
        (timerMonths * 2592000).toInt() +
        (timerYears * 31536000).toInt();
  }

  String _formatBigTime(int totalSeconds) {
    int years = totalSeconds ~/ 31536000;
    int rem = totalSeconds % 31536000;
    int months = rem ~/ 2592000;
    rem %= 2592000;
    int weeks = rem ~/ 604800;
    rem %= 604800;
    int days = rem ~/ 86400;
    rem %= 86400;
    int hours = rem ~/ 3600;
    rem %= 3600;
    int minutes = rem ~/ 60;
    int seconds = rem % 60;

    List<String> parts = [];
    if (years > 0) parts.add('$years${lang == 'ar' ? 'س' : 'y'}');
    if (months > 0) parts.add('$months${lang == 'ar' ? 'ش' : 'mo'}');
    if (weeks > 0) parts.add('$weeks${lang == 'ar' ? 'أ' : 'w'}');
    if (days > 0) parts.add('$days${lang == 'ar' ? 'ي' : 'd'}');
    if (hours > 0) parts.add('$hours${lang == 'ar' ? 'سا' : 'h'}');
    if (minutes > 0 || parts.isEmpty) parts.add('$minutes${lang == 'ar' ? 'د' : 'm'}');
    if (seconds > 0 || parts.length == 1) parts.add('$seconds${lang == 'ar' ? 'ث' : 's'}');

    return parts.join(' : ');
  }

  Widget _buildTimeInput({
    required TextEditingController controller,
    required Function(int) onChanged,
    bool clamp59 = false,
  }) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onChanged: (text) {
          int? parsed = int.tryParse(text);
          if (parsed != null && parsed >= 0) {
            int val = parsed;
            if (clamp59 && val > 59) {
              val = 59;
              controller.text = '59';
            }
            setState(() => onChanged(val));
          } else if (text.isEmpty) {
            setState(() => onChanged(0));
          }
        },
      ),
    );
  }

  Widget _buildTimeRow({
    required String label,
    required TextEditingController controller,
    required int value,
    required Function(int) onChanged,
    bool clamp59 = false,
    int step = 1,
  }) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 12)),
        SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.remove_circle, color: Colors.red),
              onPressed: value > 0 ? () => _setValue(controller, value - step, onChanged) : null,
            ),
            _buildTimeInput(
              controller: controller,
              clamp59: clamp59,
              onChanged: onChanged,
            ),
            IconButton(
              icon: Icon(Icons.add_circle, color: Colors.green),
              onPressed: () => _setValue(controller, value + step, onChanged),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimerScreen() {
    int totalSeconds = _getTotalSeconds();

    return Column(
      children: [
        Text(t.get('timerSettings'), 
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),

        Card(
          color: timerEnabled 
              ? (Theme.of(context).brightness == Brightness.dark ? Colors.green[900] : Colors.green[50])
              : (Theme.of(context).brightness == Brightness.dark ? Colors.grey[800] : Colors.grey[100]),
          child: SwitchListTile(
            secondary: Icon(
              timerEnabled ? Icons.timer : Icons.timer_off,
              color: timerEnabled ? Colors.green : Colors.grey,
              size: 32,
            ),
            title: Text(
              timerEnabled ? t.get('timerOn') : t.get('timerOff'),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              timerEnabled 
                ? (lang == 'ar' ? 'المحاصيل تحتاج وقت للنمو' : 'Crops need time to grow')
                : (lang == 'ar' ? 'المحاصيل تنمو فورا عند الري' : 'Crops grow instantly when watered'),
            ),
            value: timerEnabled,
            activeThumbColor: Colors.green,
            onChanged: (val) {
              setState(() {
                timerEnabled = val;
                if (!val) {
                  for (var item in plantedItems) {
                    if (item.growing) {
                      item.growing = false;
                      item.watered = true;
                      item.remainingSeconds = 0;
                    }
                  }
                }
              });
              _saveGame();
            },
          ),
        ),
        SizedBox(height: 16),

        if (timerEnabled) ...[
          Text(t.get('timerDesc'), 
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark ? Colors.orange[900] : Colors.orange[50],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.orange),
            ),
            child: Column(
              children: [
                Text(
                  lang == 'ar' 
                    ? 'الوقت الحالي: ${_formatBigTime(getTotalTimerSeconds())}' 
                    : 'Current: ${_formatBigTime(getTotalTimerSeconds())}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                SizedBox(height: 4),
                Text(
                  _formatBigTime(totalSeconds),
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.orange[800]),
                ),
                SizedBox(height: 16),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildTimeRow(
                      label: lang == 'ar' ? 'ثانية' : 'Seconds',
                      controller: _secondsController,
                      value: _tempTimerSeconds,
                      onChanged: (v) => _tempTimerSeconds = v,
                      clamp59: true,
                    ),
                    _buildTimeRow(
                      label: lang == 'ar' ? 'دقيقة' : 'Minutes',
                      controller: _minutesController,
                      value: _tempTimerMinutes,
                      onChanged: (v) => _tempTimerMinutes = v,
                      clamp59: true,
                    ),
                    _buildTimeRow(
                      label: lang == 'ar' ? 'ساعة' : 'Hours',
                      controller: _hoursController,
                      value: _tempTimerHours,
                      onChanged: (v) => _tempTimerHours = v,
                    ),
                    _buildTimeRow(
                      label: lang == 'ar' ? 'يوم' : 'Days',
                      controller: _daysController,
                      value: _tempTimerDays,
                      onChanged: (v) => _tempTimerDays = v,
                    ),
                    _buildTimeRow(
                      label: lang == 'ar' ? 'اسبوع' : 'Weeks',
                      controller: _weeksController,
                      value: _tempTimerWeeks,
                      onChanged: (v) => _tempTimerWeeks = v,
                    ),
                    _buildTimeRow(
                      label: lang == 'ar' ? 'شهر' : 'Months',
                      controller: _monthsController,
                      value: _tempTimerMonths,
                      onChanged: (v) => _tempTimerMonths = v,
                    ),
                    _buildTimeRow(
                      label: lang == 'ar' ? 'سنة' : 'Years',
                      controller: _yearsController,
                      value: _tempTimerYears,
                      onChanged: (v) => _tempTimerYears = v,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  lang == 'ar' ? 'اضبط الوقت ثم اضغط حفظ' : 'Adjust time then press Save',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                SizedBox(height: 12),
                ElevatedButton.icon(
                  icon: Icon(Icons.save),
                  label: Text(lang == 'ar' ? 'حفظ الاعدادات' : 'Save Settings'),
                  onPressed: () {
                    setState(() {
                      int newTotalSeconds = _getTotalSeconds();
                      timerMinutes = _tempTimerMinutes.clamp(0, 59);
                      timerSeconds = _tempTimerSeconds.clamp(0, 59);
                      timerHours = _tempTimerHours;
                      timerDays = _tempTimerDays;
                      timerWeeks = _tempTimerWeeks;
                      timerMonths = _tempTimerMonths;
                      timerYears = _tempTimerYears;
                      _tempTimerMinutes = timerMinutes;
                      _tempTimerSeconds = timerSeconds;
                      _minutesController.text = timerMinutes.toString();
                      _secondsController.text = timerSeconds.toString();
                      _hoursController.text = timerHours.toString();
                      _daysController.text = timerDays.toString();
                      _weeksController.text = timerWeeks.toString();
                      _monthsController.text = timerMonths.toString();
                      _yearsController.text = timerYears.toString();

                      // FIX: Update remainingSeconds for all growing plants
                      for (var item in plantedItems) {
                        if (item.growing) {
                          if (newTotalSeconds <= 0) {
                            item.growing = false;
                            item.watered = true;
                            item.remainingSeconds = 0;
                          } else {
                            item.remainingSeconds = newTotalSeconds;
                          }
                        }
                      }
                    });
                    _saveGame();
                    setState(() => currentScreen = GameScreen.farm);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: Size(180, 45),
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          Container(
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark ? Colors.purple[900] : Colors.purple[50],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.purple),
            ),
            child: Column(
              children: [
                Text('⚡', style: TextStyle(fontSize: 48)),
                SizedBox(height: 12),
                Text(
                  t.get('instantGrow'),
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.purple[800]),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text(
                  lang == 'ar' 
                    ? 'المحاصيل ستنمو فورا عند الري بدون انتظار'
                    : 'Crops will grow instantly when watered with no waiting',
                  style: TextStyle(fontSize: 14, color: Colors.purple[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            icon: Icon(Icons.check_circle),
            label: Text(lang == 'ar' ? 'حسنا، فهمت' : 'Got it'),
            onPressed: () => setState(() => currentScreen = GameScreen.farm),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              minimumSize: Size(180, 45),
            ),
          ),
        ],

        SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark ? Colors.blue[900] : Colors.blue[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                lang == 'ar' ? 'كيفية الاستخدام:' : 'How to use:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                timerEnabled
                  ? (lang == 'ar' 
                      ? '''1. اضبط الوقت المطلوب
2. اذهب للمزرعة وزرع البذور
3. اضغط الماء على البذرة
4. انتظر حتى ينتهي العد التنازلي
5. اجمع المحصول الناضج!'''
                      : '''1. Set desired time
2. Go to farm and plant seeds
3. Tap Water on the seed
4. Wait for countdown to finish
5. Harvest the ripe crop!''')
                  : (lang == 'ar'
                      ? '''1. اذهب للمزرعة وزرع البذور
2. اضغط الماء على البذرة
3. المحصول ينمو فورا!
4. اجمع المحصول مباشرة'''
                      : '''1. Go to farm and plant seeds
2. Tap Water on the seed
3. Crop grows instantly!
4. Harvest right away'''),
                style: TextStyle(fontSize: 12, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => currentScreen = GameScreen.farm),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
          ),
          child: Text(t.get('backFarm')),
        ),
      ],
    );
  }

  Widget _buildSettingsScreen() {
    return Column(
      children: [
        Text(t.get('selectCrops'), 
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark ? Colors.orange : Colors.grey,
            ),
          ),
          child: Column(
            children: seedTypes.map((s) {
              return Material(
                color: Colors.transparent,
                child: SwitchListTile(
                  secondary: Text(s.    seedEmoji, style: TextStyle(fontSize: 24)),
                  title: Text('${t.get(s.key)} ${t.get('seeds')}'),
                  subtitle: Text('${t.get('sellPrice')}: ${formatMoney(s.sellPrice)}'),
                  value: s.enabled,
                  activeThumbColor: Colors.green,
                  onChanged: (val) => _toggleCropEnabled(s),
                ),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: Icon(Icons.currency_exchange, color: Colors.blue),
            title: Text(t.get('currency')),
            subtitle: Text(currency == 'SAR' ? t.get('sar') : t.get('usd')),
            trailing: ElevatedButton.icon(
              icon: Icon(Icons.swap_horiz),
              label: Text(widget.lang == 'ar' ? 'تبديل' : 'Switch'),
              onPressed: () {
                _saveGame();
                widget.onToggleCurrency();
              },
            ),
          ),
        ),
        SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: Icon(Icons.language, color: Colors.purple),
            title: Text(t.get('langNow')),
            subtitle: Text(widget.lang == 'ar' ? t.get('arabic') : t.get('english')),
            trailing: ElevatedButton.icon(
              icon: Icon(Icons.translate),
              label: Text(t.get('switchLang')),
              onPressed: () {
                _saveGame();
                widget.onToggleLang();
              },
            ),
          ),
        ),
        SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: Icon(
              widget.themeMode == ThemeMode.dark ? Icons.dark_mode : widget.themeMode == ThemeMode.system ? Icons.settings_brightness : Icons.light_mode,
              color: Colors.orange,
            ),
            title: Text(t.get('theme'), style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              widget.themeMode == ThemeMode.dark ? t.get('darkMode') : widget.themeMode == ThemeMode.system ? t.get('systemMode') : t.get('lightMode'),
            ),
            trailing: ElevatedButton.icon(
              icon: Icon(Icons.swap_horiz),
              label: Text(
                widget.themeMode == ThemeMode.dark ? t.get('systemMode') : widget.themeMode == ThemeMode.system ? t.get('lightMode') : t.get('darkMode'),
              ),
              onPressed: () => widget.onToggleTheme(),
            ),
          ),
        ),
        SizedBox(height: 8),
        Card(
          child: SwitchListTile(
            secondary: Icon(Icons.gamepad, color: Colors.teal),
            title: Text(
              lang == 'ar' ? 'عصا التحكم العائمة' : 'Floating Joystick',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              useJoystick 
                ? (lang == 'ar' ? 'مفعلة - اسحب لتحريك الفلاح' : 'Enabled - Drag to move farmer')
                : (lang == 'ar' ? 'معطلة - استخدم الأسهم' : 'Disabled - Use arrow buttons'),
            ),
            value: useJoystick,
            activeThumbColor: Colors.teal,
            onChanged: (val) {
              setState(() {
                useJoystick = val;
              });
              _saveGame();
            },
          ),
        ),
        SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: Icon(Icons.face, color: Colors.brown),
            title: Text(
              lang == 'ar' ? 'تغيير شكل المزارع' : 'Change Farmer Look',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              farmerEmoji == '👨‍🌾'
                ? (lang == 'ar' ? 'مزارع 👨‍🌾' : 'Male Farmer 👨‍🌾')
                : (lang == 'ar' ? 'مزارعة 👩‍🌾' : 'Female Farmer 👩‍🌾'),
            ),
            trailing: ElevatedButton.icon(
              icon: Icon(Icons.swap_horiz),
              label: Text(farmerEmoji == '👨‍🌾' ? '👩‍🌾' : '👨‍🌾'),
              onPressed: () {
                setState(() {
                  farmerEmoji = farmerEmoji == '👨‍🌾' ? '👩‍🌾' : '👨‍🌾';
                });
                _saveGame();
              },
            ),
          ),
        ),
        SizedBox(height: 8),
        Card(
          child: SwitchListTile(
            secondary: Icon(Icons.info_outline, color: Colors.green),
            title: Text(
              lang == 'ar' ? 'إظهار معلومات المزروعات' : 'Show Planted Info',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              showPlantedInfo
                ? (lang == 'ar' ? 'معلومات المزروعات ظاهرة بجانب التربة' : 'Planted info is visible next to the field')
                : (lang == 'ar' ? 'معلومات المزروعات مخفية' : 'Planted info is hidden'),
            ),
            value: showPlantedInfo,
            activeThumbColor: Colors.green,
            onChanged: (val) {
              setState(() => showPlantedInfo = val);
              _saveGame();
            },
          ),
        ),
        SizedBox(height: 8),
        Card(
          child: SwitchListTile(
            secondary: Icon(Icons.person_off, color: Colors.orange),
            title: Text(
              lang == 'ar' ? 'إخفاء المساعد بورت' : 'Hide Assistant bort',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              showAssistant
                ? (lang == 'ar' ? 'المساعد بورت ظاهر في المزرعة' : 'Assistant bort is visible on the farm')
                : (lang == 'ar' ? 'المساعد بورت مخفي' : 'Assistant bort is hidden'),
            ),
            value: showAssistant,
            activeThumbColor: Colors.orange,
            onChanged: (val) {
              setState(() => showAssistant = val);
              _saveGame();
            },
          ),
        ),
        SizedBox(height: 8),
        Card(
          color: Theme.of(context).brightness == Brightness.dark ? Colors.red[900] : Colors.red[50],
          child: ListTile(
            leading: Icon(Icons.restore, color: Colors.red),
            title: Text(
              lang == 'ar' ? 'إعادة الضبط المصنع' : 'Factory Reset',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
            ),
            subtitle: Text(
              lang == 'ar' ? 'مسح كل البيانات وإعادة اللعبة للبداية' : 'Clear all data and restart the game',
              style: TextStyle(fontSize: 12, color: Colors.red[700]),
            ),
            onTap: _showResetDialog,
          ),
        ),
        SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => currentScreen = GameScreen.farm),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
          ),
          child: Text(t.get('backFarm')),
        ),
      ],
    );
  }

  Widget _buildNavBar() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem('🚜', t.get('farm'), GameScreen.farm),
          _navItem('🏪', t.get('market'), GameScreen.market),
          _navItem('🛒', t.get('shop'), GameScreen.shop),
          _navItem('⏱️', t.get('timer'), GameScreen.timer),
          _navItem('⚙️', t.get('settings'), GameScreen.settings),
        ],
      ),
    );
  }

  Widget _navItem(String emoji, String label, GameScreen screen) {
    bool isActive = currentScreen == screen;
    return InkWell(
      onTap: () => setState(() => currentScreen = screen),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isActive 
              ? (Theme.of(context).brightness == Brightness.dark ? Colors.green[900] : Colors.green[100])
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: TextStyle(fontSize: 20)),
            Text(label, style: TextStyle(fontSize: 9, 
              color: isActive ? Colors.green : Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildBtn(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(minimumSize: Size(50, 40), padding: EdgeInsets.zero),
      child: Text(label, style: TextStyle(fontSize: 20, color: Colors.green)),
    );
  }

  Widget _buildAssistantButton() {
    return Padding(
      padding: EdgeInsets.only(top: 8),
      child: GestureDetector(
        onTap: _showAssistantSheet,
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
            ],
          ),
          child: Center(
            child: Text('🤖', style: TextStyle(fontSize: 28)),
          ),
        ),
      ),
    );
  }

  void _showResetDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(lang == 'ar' ? 'إعادة الضبط المصنع' : 'Factory Reset'),
        content: Text(lang == 'ar'
          ? 'هل أنت متأكد؟ سيتم مسح كل بيانات اللعبة ولن يمكنك التراجع.'
          : 'Are you sure? All game data will be cleared. This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(lang == 'ar' ? 'إلغاء' : 'Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _factoryReset();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(lang == 'ar' ? 'تأكيد الحذف' : 'Reset',
              style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Future<void> _factoryReset() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('farmerGame_v11');
      await prefs.remove('farmgame_has_played');
    } catch (_) {}
    setState(() {
      money = 0;
      currency = 'SAR';
      farmerX = 120;
      farmerY = 100;
      farmerEmoji = '👨‍🌾';
      timerEnabled = false;
      useJoystick = false;
      showAssistant = true;
      showPlantedInfo = true;
      timerMinutes = timerSeconds = timerHours = timerDays = 0;
      timerWeeks = timerMonths = timerYears = 0;
      _tempTimerMinutes = _tempTimerSeconds = 0;
      _tempTimerHours = _tempTimerDays = 0;
      _tempTimerWeeks = _tempTimerMonths = 0;
      _tempTimerYears = 0;
      plantedItems.clear();
      basket.clear();
      _assistantMessages.clear();
      for (var s in seedTypes) {
        s.inventory = 0;
        s.enabled = true;
        basket[s.key] = 0;
      }
      seedTypes.firstWhere((s) => s.key == 'tomato').inventory = 3;
      seedTypes.firstWhere((s) => s.key == 'cucumber').inventory = 2;
      seedTypes.firstWhere((s) => s.key == 'apple').inventory = 2;
      seedTypes.firstWhere((s) => s.key == 'carrot').inventory = 2;
      seedTypes.firstWhere((s) => s.key == 'lemon').inventory = 1;
      gameMode = GameMode.normal;
      selectedSeed = null;
      currentScreen = GameScreen.farm;
    });
    widget.onFactoryReset();
  }

  void _showAssistantSheet() {
    if (_assistantMessages.isEmpty) {
      _assistantMessages.add(_ChatMessage(
        lang == 'ar' ? 'مرحباً! كيف يمكنني مساعدتك؟ 🙋' : 'Hello! How can I help you? 🙋',
        false,
      ));
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.7,
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('🤖', style: TextStyle(fontSize: 24)),
                      SizedBox(width: 8),
                      Text(t.get('assistant'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Spacer(),
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  Divider(),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _assistantMessages.length,
                      itemBuilder: (context, index) {
                        final msg = _assistantMessages[index];
                        return Align(
                          alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: msg.isUser ? Colors.green[100] : Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(msg.text, style: TextStyle(fontSize: 14)),
                          ),
                        );
                      },
                    ),
                  ),
                  Divider(),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _assistantInput,
                          decoration: InputDecoration(
                            hintText: t.get('typeHere'),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                          onSubmitted: (val) {
                            if (val.trim().isNotEmpty) {
                              _sendMessage(val.trim(), setSheetState);
                            }
                          },
                        ),
                      ),
                      SizedBox(width: 8),
                      IconButton(
                        icon: Icon(Icons.send, color: Colors.orange),
                        onPressed: () {
                          if (_assistantInput.text.trim().isNotEmpty) {
                            _sendMessage(_assistantInput.text.trim(), setSheetState);
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _sendMessage(String text, void Function(void Function()) setSheetState) {
    setState(() {
      _assistantMessages.add(_ChatMessage(text, true));
    });
    setSheetState(() {});
    _assistantInput.clear();
    _askGemini(text, setSheetState);
  }

  Future<void> _askGemini(String prompt, void Function(void Function()) setSheetState) async {
    try {
      final response = await http.post(
        Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$geminiApiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [{
            'parts': [{'text': '''You are a friendly assistant for a farming game called "World Farmer Farm". The player has:
Money: ${formatMoney(money)} | Screen: ${currentScreen.name} | Mode: ${gameMode.name} | Crops planted: ${plantedItems.length} | Basket items: ${basket.entries.where((e) => e.value > 0).length}
Answer briefly (1-2 sentences) in the SAME LANGUAGE as the user's question. Be helpful and friendly.
User: $prompt'''}]
          }],
          'generationConfig': {
            'maxOutputTokens': 300,
          },
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final reply = data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? 'Sorry, no response.';
        setState(() {
          _assistantMessages.add(_ChatMessage(reply, false));
        });
        setSheetState(() {});
        return;
      }
    } catch (_) {}
    // Fallback to local response
    final reply = _getLocalResponse(prompt);
    setState(() {
      _assistantMessages.add(_ChatMessage(reply, false));
    });
    setSheetState(() {});
  }

  String _getLocalResponse(String input) {
    final isAr = RegExp(r'[\u0600-\u06FF]').hasMatch(input);
    final q = input.toLowerCase().trim();
    final canPlant = seedTypes.any((s) => s.enabled && s.inventory > 0);
    final hasUnwatered = plantedItems.any((p) => !p.growing && !p.watered);
    final hasReady = plantedItems.any((p) => p.watered);
    final basketCount = basket.entries.where((e) => e.value > 0).length;

    String tr(String ar, String en) => isAr ? ar : en;

    // General conversation
    if (RegExp(r'^(hello|hi|hey|مرحبا|اهلا|الو|سلام|صباح الخير|مساء الخير|مسا الخير)').hasMatch(q)) {
      return tr('مرحباً! 👋 كيف أقدر أساعدك؟', 'Hello! 👋 How can I help you?');
    }
    if (RegExp(r'(شكرا|شكراً|thanks?|merci|thx)').hasMatch(q)) {
      return tr('العفو، في خدمتك دائماً 🙏', 'You\'re welcome, always at my service 🙏');
    }
    if (RegExp(r'(كيف (حالك|حال)|how.*(are|doing)|ازيك|عامل إيه|عامل ايه)').hasMatch(q)) {
      return tr('أنا بخير الحمدلله! كيف أقدر أساعدك اليوم؟ 😊', 'I\'m good alhamdulillah! How can I help you today? 😊');
    }
    if (RegExp(r'(ما (اسمك|اسماك)|your.*name|what.*name|منو أنت|من انت|عرفني)').hasMatch(q)) {
      return tr('اسمي 🤖، أنا مساعدك في لعبة المزرعة!', 'My name is 🤖, I\'m your farm game assistant!');
    }
    if (RegExp(r'(باي|bye|مع السلامة|goodbye|سلام|تصبح|تصبحون)').hasMatch(q)) {
      return tr('مع السلامة! 👋 ارجع أسألني أي وقت', 'Goodbye! 👋 Come back anytime');
    }
    if (RegExp(r'^(تمام|حسنا|حاضر|ok|okay|nice|great|awesome|ممتاز|جميل|كويس|طيب)').hasMatch(q)) {
      return tr('تمام! أي شيء ثاني تحتاجه؟ 😊', 'Great! Anything else you need? 😊');
    }
    if (RegExp(r'(نعم|لا|ايوه|ايوا|aha|اه)').hasMatch(q) && q.length < 10) {
      return tr('😊 كيف أقدر أساعدك في المزرعة؟', '😊 How can I help you with the farm?');
    }

    // Settings / إعدادات
    if (RegExp(r'(إعدادات|أعدادات|اعدادات|إعداد|أعداد|اعداد|setting|language|theme|مظهر|داكن|فاتح|جويستيك|joystick)').hasMatch(q)) {
      return tr('⚙️ من شاشة الإعدادات: تغيير اللغة 🇸🇦🇺🇸، العملة 💵، المظهر فاتح/داكن 🌗، وتفعيل الجويستيك 🎮', '⚙️ In Settings: change language 🇸🇦🇺🇸, currency 💵, light/dark theme 🌗, and enable joystick 🎮');
    }

    // Timer / مؤقت
    if (RegExp(r'(مؤقت|timer|وقت|نمو|grow.*time|مدة|speed|time)').hasMatch(q)) {
      return tr('⏱️ اذهب لشاشة المؤقت من القائمة السفلية. اضبط مدة النمو بالساعات/الدقائق/الأيام، أو فعّل "نمو فوري"', '⏱️ Go to Timer from the bottom nav. Set growth duration in hours/minutes/days, or enable "Instant Grow"');
    }

    // Plant / زراعة
    if (RegExp(r'(how.*plant|ازرع|زراعة|زرع|بذور|seed|بذرة|plants?.*grow)').hasMatch(q)) {
      if (!canPlant) return tr('🛒 معكش بذور! اشتري من المتجر (التبويب الرابع) ثم اختر البذرة واضغط على الأرض', '🛒 No seeds! Buy from the shop (4th tab), then pick a seed and tap the ground');
      return tr('🌱 اختر بذرة من المربع تحت الحقل، راح تفعّل "وضع الزراعة". بعدها اضغط على الأرض عشان تزرع', '🌱 Pick a seed from the box below the field to enter "Planting Mode". Then tap the ground to plant');
    }

    // Water / سقي
    if (RegExp(r'(how.*water|سقي|ري|ماء|water|اسقي| irrigation)').hasMatch(q)) {
      if (!hasUnwatered) return tr('💧 كل النباتات مسقية الحمدلله! إذا زرعت جديدة ارجع اسقيها', '💧 All plants are watered alhamdulillah! If you plant new ones, come back to water them');
      return tr('💧 اضغط زر "ماء" بجنب البذور، راح تفعّل "وضع الري". بعدها اضغط على النباتات اللي مو مسقية', '💧 Press the "Water" button next to seeds to enter "Watering Mode". Then tap unwatered plants');
    }

    // Harvest / حصاد
    if (RegExp(r'(حصاد|harvest|احصد|قطف|نضج|جاهز|ready|grown|كبر)').hasMatch(q)) {
      if (!hasReady) return tr('🌿 لسه في نمو. استنى شوي أو قلل مدة النمو من المؤقت', '🌿 Still growing. Wait a bit or reduce growth time in the Timer');
      return tr('🍅 المحصول اللي نضج يظهر بحجم كبير! اضغط عليه عشان يضاف لسلتك تلقائياً', '🍅 Ripe crops appear larger! Tap them to add automatically to your basket');
    }

    // Money / فلوسي
    if (RegExp(r'(فلوسي|رصيدي|كم فلوس|كم معك|كم عندك|ميزانية|my.*money|my.*balance|how.*money|budget)').hasMatch(q)) {
      return isAr ? '💰 رصيدك الحالي: ${formatMoney(money)}' : '💰 Your balance: ${formatMoney(money)}';
    }

    // Sell / بيع
    if (RegExp(r'(how.*sell|بيع|سلة|basket|market|سوق|سوبر|supermarket|ربح|كسب)').hasMatch(q)) {
      if (basketCount == 0) return tr('🧺 السلة فاضية. احصد محاصيل ناضجة أولاً، ثم اذهب للسوبر ماركت', '🧺 Basket is empty. Harvest ripe crops first, then go to the Market');
      return tr('🏪 اذهب للسوبر ماركت من القائمة السفلية، راح تشوف فاتورة البيع. اضغط "بيع الكل" 🟢', '🏪 Go to Market from the bottom nav to see the sales bill. Press "Sell All" 🟢');
    }

    // My status / حالتي
    if (RegExp(r'(my.*(state|status|progress)|حالتي|تقدمي|وضعي|عندي|أين|report|تقرير)').hasMatch(q)) {
      return tr('💰 ${formatMoney(money)} | 🌱 ${canPlant ? "عندك بذور" : "ماعندك بذور"} | 🌿 ${plantedItems.length} مزروعة | 🧺 $basketCount أنواع في السلة', '💰 ${formatMoney(money)} | 🌱 ${canPlant ? "Have seeds" : "No seeds"} | 🌿 ${plantedItems.length} planted | 🧺 $basketCount types in basket');
    }

    // Joystick / أزرار
    if (RegExp(r'(joystick|اسهم|dpad|أزرار|تحريك|حركة|move|arrow)').hasMatch(q)) {
      return tr('🎮 في الإعدادات تقدر تفعيل الجويستيك (عصا تحكم) بدل الأزرار. الجويستيك أسهل للتحريك', '🎮 In Settings you can enable the joystick instead of arrow buttons. The joystick is easier for moving');
    }

    // Shop / متجر
    if (RegExp(r'(متجر|shop|buy|اشتري|شراء|بذور|seeds?\s)').hasMatch(q)) {
      final seedCount = seedTypes.where((s) => s.enabled).length;
      return tr('🛒 في المتجر $seedCount نوع بذرة. كل نوع له سعر شراء وبيع مختلف. اشتري البذور وازرعها', '🛒 The shop has $seedCount seed types. Each has different buy/sell prices. Buy seeds and plant them');
    }

    // Help / مساعدة عامة
    if (RegExp(r'(help|مساعدة|ماذا|what|how|do|افعل|لعب|game|طريقة|تعليم|شرح|دروس|tutorial)').hasMatch(q)) {
      if (money == 0 && plantedItems.isEmpty) {
        return tr('🌾 ابدأ باشتراء بذور رخيصة (زي الطماطم) من المتجر، ازرعها، اسقها، احصدها، وبعها. كرر عشان تكبر فلوسك!', '🌾 Start by buying cheap seeds (like tomato) from the shop, plant, water, harvest, sell. Repeat to grow your money!');
      }
      return tr('🤔 تقدر تسألني عن: الزراعة 🌱، السقي 💧، الحصاد 🍅، البيع 🏪، المؤقت ⏱️، الإعدادات ⚙️، أو حالتك 📊', '🤔 You can ask me about: planting 🌱, watering 💧, harvesting 🍅, selling 🏪, timer ⏱️, settings ⚙️, or your status 📊');
    }

    // Specific crop info
    for (var s in seedTypes) {
      if (q.contains(s.key) || q.contains(t.get(s.key).toLowerCase())) {
        return tr('${s.emoji} ${t.get(s.key)}: سعر الشراء ${formatMoney(s.buyPrice)}، سعر البيع ${formatMoney(s.sellPrice)}. ${s.inventory} بذور عندك', '${s.emoji} ${t.get(s.key)}: Buy ${formatMoney(s.buyPrice)}, Sell ${formatMoney(s.sellPrice)}. You have ${s.inventory} seeds');
      }
    }

    // Smart fallback based on context
    if (money == 0 && plantedItems.isEmpty) {
      return tr('🌾 ابدأ باشتراء بذور رخيصة من المتجر! عندك 0 ريال 😅', '🌾 Start by buying cheap seeds from the shop! You have 0 money 😅');
    }
    if (hasReady) return tr('🍅 عندك محاصيل ناضجة! اضغط عليها عشان تجمعها وبيعها في السوبر ماركت', '🍅 You have ripe crops! Tap them to collect and sell at the Market');
    if (hasUnwatered) return tr('💧 نباتاتك عطشانة! ادخل وضع الري واسقيها', '💧 Your plants are thirsty! Enter Watering Mode and water them');
    if (canPlant) return tr('🌱 عندك بذور جاهزة. ازرعها في الأرض الفارغة', '🌱 You have seeds ready. Plant them in empty ground');
    if (basketCount > 0) return tr('🧺 السلة فيها $basketCount أنواع! روح السوبر ماركت وبيعها', '🧺 Basket has $basketCount types! Go to Market and sell them');
    return tr('🌾 شو رايك تشتري بذور من المتجر وتبدأ تزرع؟', '🌾 Why not buy some seeds from the shop and start planting?');
  }

}