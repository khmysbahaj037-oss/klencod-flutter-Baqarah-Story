import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const BaqarahStoryApp());
}

class BaqarahStoryApp extends StatelessWidget {
  const BaqarahStoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'قصة البقرة',
      theme: ThemeData.dark(),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: ReelsStoryScreen(),
      ),
    );
  }
}

class ReelsStoryScreen extends StatefulWidget {
  const ReelsStoryScreen({super.key});

  @override
  State<ReelsStoryScreen> createState() => _ReelsStoryScreenState();
}

class _ReelsStoryScreenState extends State<ReelsStoryScreen> with SingleTickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  late AnimationController _zoomController;
  int _currentScene = 0;
  int _currentIndex = 0;

  final List<String> _audioFiles = List.of({
    '002067.mp3',
    '002068.mp3',
    '002069.mp3',
    '002070.mp3',
    '002071.mp3',
    '002072.mp3',
    '002073.mp3',
  });

  final List<String> _sceneImages = List.of({
    'assets/1.jpg',
    'assets/2.jpg',
    'assets/3.jpg',
    'assets/2.jpg',
    'assets/4.jpg',
    'assets/5.jpg',
    'assets/6.jpg',
  });

  final List<String> _sceneTitles = List.of({
    'الآية (٦٧) | بداية الأمر الإلهي',
    'الآية (٦٨) | الجدال الأول: العمر',
    'الآية (٦٩) | الجدال الثاني: اللون',
    'الآية (٧٠) | كثرة التردد والمحاورة',
    'الآية (٧١) | التشديد والذبح',
    'الآية (٧٢) | سر القتيل وكشف الحقيقة',
    'الآية (٧٣) | معجزة إحياء الموتى',
  });

  final List<String> _sceneAyahs = List.of({
    '﴿وَإِذْ قَالَ مُوسَىٰ لِقَوْمِهِ إِنَّ اللَّهَ يَأْمُرُكُمْ أَن تَذْبَحُوا بَقَرَةً ۖ قَالُوا أَتَتَّخِذُنَا هُزُوًا ۖ قَالَ أَعُوذُ بِاللَّهِ أَنْ أَكُونَ مِنَ الْجَاهِلِينَ﴾',
    '﴿قَالُوا ادْعُ لَنَا رَبَّكَ يُبَيِّن لَّنَا مَا هِيَ ۚ قَالَ إِنَّهُ يَقُولُ إِنَّهَا بَقَرَةٌ لَّا فَارِضٌ وَلَا بِكْرٌ عَوَانٌ بَيْنَ ذَٰلِكَ ۖ فَافْعَلُوا مَا تُؤْمَرُونَ﴾',
    '﴿قَالُوا ادْعُ لَنَا رَبَّكَ يُبَيِّن لَّنَا مَا لَوْنُهَا ۚ قَالَ إِنَّهُ يَقُولُ إِنَّهَا بَقَرَةٌ صَفْرَاءُ فَاقِعٌ لَّوْنُهَا تَسُرُّ النَّاظِرِينَ﴾',
    '﴿قَالُوا ادْعُ لَنَا رَبَّكَ يُبَيِّن لَّنَا مَا هِيَ إِنَّ الْبَقَرَ تَشَابَهَ عَلَيْنَا وَإِنَّا إِن شَاءَ اللَّهُ لَمُهْتَدُونَ﴾',
    '﴿قَالَ إِنَّهُ يَقُولُ إِنَّهَا بَقَرَةٌ لَّا ذَلُولٌ تُثِيرُ الْأَرْضَ وَلَا تَسْقِي الْحَرْثَ مُسَلَّمَةٌ لَّا شِيَةَ فِيهَا ۚ قَالُوا الْآنَ جِئْتَ بِالْحَقِّ ۚ فَذَبَحُوهَا وَمَا كَادُوا يَفْعَلُونَ﴾',
    '﴿وَإِذْ قَتَلْتُمْ نَفْسًا فَادَّارَأْتُمْ فِيهَا ۖ وَاللَّهُ مُخْرِجٌ مَّا كُنتُمْ تَكْتُمُونَ﴾',
    '﴿فَقُلْنَا اضْرِبُوهُ بِبَعْضِهَا ۚ كَذَٰلِكَ يُحْيِي اللَّهُ الْمَوْتَىٰ وَيُرِيكُمْ آيَاتِهِ لَعَلَّكُمْ تَعْقِلُونَ﴾',
  });

  final List<String> _sceneNotes = List.of({
    'أمرهم الله بذبح بقرة، فاتهموا موسى بالسخرية بدلاً من المسارعة للتنفيذ.',
    'سألوا عن عمرها؛ فجاء الوصف: متوسطة العمر، لا كبيرة هرمة ولا صغيرة.',
    'سألوا عن لونها؛ فجاء الوصف: شديدة الصفرة، صافية اللون تسر الناظرين.',
    'عادوا للمحاورة والجدال للمرة الثالثة بحجة تشابه البقر عليهم.',
    'شددوا على أنفسهم فشدد الله عليهم: غير عاملة، سليمة، ولونها موحد.',
    'كانت القصة بسبب قتيل في بني إسرائيل تقاذفوا التهمة في قتله.',
    'ضربوا القتيل بجزء من البقرة فأحياه الله وأخبر عن قاتله أمام الجميع.',
  });

  @override
  void initState() {
    super.initState();
    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    );

    _audioPlayer.onPlayerComplete.listen((event) {
      if (_currentIndex < _audioFiles.length - 1) {
        _currentIndex++;
        _playScene(_currentIndex);
      } else {
        setState(() {
          _currentScene = 8;
        });
      }
    });
  }

  Future<void> _startStory() async {
    _currentIndex = 0;
    await _playScene(0);
  }

  Future<void> _playScene(int index) async {
    setState(() {
      _currentScene = index + 1;
    });
    _zoomController.reset();
    _zoomController.forward();
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(_audioFiles[index]));
  }

  @override
  void dispose() {
    _zoomController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_currentScene == 0) {
      return Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/1.jpg', fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.6)),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('سورة البقرة | الآيات (٦٧ - ٧٣)', style: TextStyle(fontSize: 18, color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  const Text('قصة البقرة', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 15),
                  const Text('تلاوة القارئ الشيخ ياسر الدوسري\nعرض بصري عمودي متكامل', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Colors.white70, height: 1.6)),
                  const SizedBox(height: 40),
                  ElevatedButton.icon(
                    onPressed: _startStory,
                    icon: const Icon(Icons.play_arrow, color: Colors.black, size: 28),
                    label: const Text('ابدأ العرض الآن', style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700), padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (_currentScene == 8) {
      return Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/6.jpg', fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.7)),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.auto_awesome, color: Color(0xFFFFD700), size: 60),
                  const SizedBox(height: 16),
                  const Text('الدرس المستفاد', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFFFFD700))),
                  const SizedBox(height: 20),
                  const Text('١. قدرة الله المطلقة على إحياء الموتى.\n٢. خطورة التشديد وكثرة الجدال في أوامر الله.', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, color: Colors.white, height: 1.8)),
                  const SizedBox(height: 35),
                  ElevatedButton.icon(
                    onPressed: _startStory,
                    icon: const Icon(Icons.replay, color: Colors.black),
                    label: const Text('إعادة العرض', style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700), padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    int idx = _currentScene - 1;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _zoomController,
            builder: (context, child) {
              double scale = 1.0 + (_zoomController.value * 0.14);
              return Transform.scale(
                scale: scale,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 900),
                  child: Image.asset(
                    _sceneImages[idx],
                    key: ValueKey(_sceneImages[idx] + idx.toString()),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              );
            },
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.55),
                  Colors.transparent,
                  Colors.black.withOpacity(0.88),
                ],
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: (_currentScene / 7.0),
                          minHeight: 5,
                          backgroundColor: Colors.white24,
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFD700)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFFFD700), width: 1)),
                        child: Text(_sceneTitles[idx], style: const TextStyle(fontSize: 16, color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 600),
                    child: Container(
                      key: ValueKey(idx),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.65),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.6), width: 1.5),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _sceneAyahs[idx],
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white, height: 1.7),
                          ),
                          const SizedBox(height: 12),
                          Divider(color: const Color(0xFFFFD700).withOpacity(0.4)),
                          const SizedBox(height: 8),
                          Text(
                            _sceneNotes[idx],
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16, color: Color(0xFFFFE082), height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
