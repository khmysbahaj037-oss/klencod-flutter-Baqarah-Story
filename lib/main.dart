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
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F2EB),
        fontFamily: 'serif',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: StoryPlayerScreen(),
      ),
    );
  }
}

class StoryPlayerScreen extends StatefulWidget {
  const StoryPlayerScreen({super.key});

  @override
  State<StoryPlayerScreen> createState() => _StoryPlayerScreenState();
}

class _StoryPlayerScreenState extends State<StoryPlayerScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _currentScene = 0;
  bool _isPlaying = false;

  final String _host = 'everyayah.com';
  final String _folder = 'data/Yasser_Ad-Dussary_128kbps';
  late final List<String> _ayahUrls = [
    'https://$_host/$_folder/002067.mp3',
    'https://$_host/$_folder/002068.mp3',
    'https://$_host/$_folder/002069.mp3',
    'https://$_host/$_folder/002070.mp3',
    'https://$_host/$_folder/002071.mp3',
    'https://$_host/$_folder/002072.mp3',
    'https://$_host/$_folder/002073.mp3',
  ];

  int _currentAudioIndex = 0;

  @override
  void initState() {
    super.initState();
    _audioPlayer.onPlayerComplete.listen((event) {
      if (_currentAudioIndex < _ayahUrls.length - 1) {
        _currentAudioIndex++;
        _playCurrentAyah();
      } else {
        setState(() {
          _isPlaying = false;
          _currentScene = 8;
        });
      }
    });
  }

  Future<void> _startPresentation() async {
    setState(() {
      _isPlaying = true;
      _currentAudioIndex = 0;
    });
    await _playCurrentAyah();
  }

  Future<void> _playCurrentAyah() async {
    setState(() {
      _currentScene = _currentAudioIndex + 1;
    });
    await _audioPlayer.play(UrlSource(_ayahUrls[_currentAudioIndex]));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = _currentScene == 0 ? 0.0 : (_currentScene / 8.0);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.92,
            height: MediaQuery.of(context).size.height * 0.88,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8F5),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFD4AF37), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD4AF37).withOpacity(0.15),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    const Text(
                      'تفسير سورة البقرة | الآيات (٦٧ - ٧٣)',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C)),
                    ),
                    const SizedBox(height: 8),
                    Divider(color: const Color(0xFFD4AF37).withOpacity(0.4)),
                  ],
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 700),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.96, end: 1.0).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: _buildSceneContent(_currentScene),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFEAE3D2),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSceneContent(int scene) {
    switch (scene) {
      case 0:
        return Column(
          key: const ValueKey(0),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_stories, size: 60, color: Color(0xFFD4AF37)),
            const SizedBox(height: 20),
            const Text('قصة البقرة', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1E3F20))),
            const SizedBox(height: 15),
            const Text('عرض بصري لتفسير الآيات (٦٧ - ٧٣)\nبصوت القارئ الشيخ ياسر الدوسري', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Color(0xFF4A473E), height: 1.6)),
            const SizedBox(height: 35),
            ElevatedButton.icon(
              onPressed: _startPresentation,
              icon: const Icon(Icons.play_arrow, color: Colors.white),
              label: const Text('ابدأ العرض والتلاوة', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E3F20), padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
            ),
          ],
        );
      case 1:
        return Column(
          key: const ValueKey(1),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('الآية (٦٧) | بداية الأمر', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 12),
            _ayahBox('﴿وَإِذْ قَالَ مُوسَىٰ لِقَوْمِهِ إِنَّ اللَّهَ يَأْمُرُكُمْ أَن تَذْبَحُوا بَقَرَةً ۖ قَالُوا أَتَتَّخِذُنَا هُزُوًا ۖ قَالَ أَعُوذُ بِاللَّهِ أَنْ أَكُونَ مِنَ الْجَاهِلِينَ﴾'),
            const SizedBox(height: 15),
            const Text('أمرهم الله بذبح بقرة، فاتهموا موسى بالسخرية بدلاً من المسارعة للتنفيذ.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, color: Color(0xFF4A473E), height: 1.5)),
          ],
        );
      case 2:
        return Column(
          key: const ValueKey(2),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('الآية (٦٨) | الجدال الأول: العمر', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 12),
            _ayahBox('﴿قَالُوا ادْعُ لَنَا رَبَّكَ يُبَيِّن لَّنَا مَا هِيَ ۚ قَالَ إِنَّهُ يَقُولُ إِنَّهَا بَقَرَةٌ لَّا فَارِضٌ وَلَا بِكْرٌ عَوَانٌ بَيْنَ ذَٰلِكَ ۖ فَافْعَلُوا مَا تُؤْمَرُونَ﴾'),
            const SizedBox(height: 12),
            _infoBadge('❌ لا كبيرة هرمة  |  ❌ لا صغيرة  |  ✅ متوسطة العمر'),
          ],
        );
      case 3:
        return Column(
          key: const ValueKey(3),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('الآية (٦٩) | الجدال الثاني: اللون', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 12),
            Container(width: 55, height: 55, decoration: BoxDecoration(color: const Color(0xFFF4C430), shape: BoxShape.circle, boxShadow: [BoxShadow(color: const Color(0xFFF4C430).withOpacity(0.6), blurRadius: 20)])),
            const SizedBox(height: 12),
            _ayahBox('﴿قَالُوا ادْعُ لَنَا رَبَّكَ يُبَيِّن لَّنَا مَا لَوْنُهَا ۚ قَالَ إِنَّهُ يَقُولُ إِنَّهَا بَقَرَةٌ صَفْرَاءُ فَاقِعٌ لَّوْنُهَا تَسُرُّ النَّاظِرِينَ﴾'),
            const SizedBox(height: 10),
            const Text('شديدة الصفرة، صافية اللون، تُعجب الناظرين.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, color: Color(0xFF4A473E))),
          ],
        );
      case 4:
        return Column(
          key: const ValueKey(4),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('الآية (٧٠) | الإصرار على السؤال', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 15),
            _ayahBox('﴿قَالُوا ادْعُ لَنَا رَبَّكَ يُبَيِّن لَّنَا مَا هِيَ إِنَّ الْبَقَرَ تَشَابَهَ عَلَيْنَا وَإِنَّا إِن شَاءَ اللَّهُ لَمُهْتَدُونَ﴾'),
            const SizedBox(height: 15),
            const Text('عادوا للسؤال للمرة الثالثة بحجة تشابه البقر عليهم، وذكروا المشيئة أخيراً.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, color: Color(0xFF4A473E), height: 1.5)),
          ],
        );
      case 5:
        return Column(
          key: const ValueKey(5),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('الآية (٧١) | التشديد والذبح', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 10),
            _ayahBox('﴿قَالَ إِنَّهُ يَقُولُ إِنَّهَا بَقَرَةٌ لَّا ذَلُولٌ تُثِيرُ الْأَرْضَ وَلَا تَسْقِي الْحَرْثَ مُسَلَّمَةٌ لَّا شِيَةَ فِيهَا ۚ قَالُوا الْآنَ جِئْتَ بِالْحَقِّ ۚ فَذَبَحُوهَا وَمَا كَادُوا يَفْعَلُونَ﴾'),
            const SizedBox(height: 10),
            _infoBadge('✅ غير عاملة  |  ✅ سليمة من العيوب  |  ✅ لون موحد'),
          ],
        );
      case 6:
        return Column(
          key: const ValueKey(6),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('⚖️', style: TextStyle(fontSize: 40)),
            const Text('الآية (٧٢) | سر القصة والقتيل', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 12),
            _ayahBox('﴿وَإِذْ قَتَلْتُمْ نَفْسًا فَادَّارَأْتُمْ فِيهَا ۖ وَاللَّهُ مُخْرِجٌ مَّا كُنتُمْ تَكْتُمُونَ﴾'),
            const SizedBox(height: 12),
            const Text('كانت القصة بسبب قتيل في بني إسرائيل تقاذفوا التهمة في قتله، فأراد الله كشف الحقيقة.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, color: Color(0xFF4A473E), height: 1.5)),
          ],
        );
      case 7:
        return Column(
          key: const ValueKey(7),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('✨', style: TextStyle(fontSize: 40)),
            const Text('الآية (٧٣) | معجزة إحياء الموتى', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 12),
            _ayahBox('﴿فَقُلْنَا اضْرِبُوهُ بِبَعْضِهَا ۚ كَذَٰلِكَ يُحْيِي اللَّهُ الْمَوْتَىٰ وَيُرِيكُمْ آيَاتِهِ لَعَلَّكُمْ تَعْقِلُونَ﴾'),
            const SizedBox(height: 12),
            const Text('ضربوا القتيل بجزء من البقرة فأحياه الله وأخبر عن قاتله أمام الجميع.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, color: Color(0xFF4A473E), height: 1.5)),
          ],
        );
      case 8:
      default:
        return Column(
          key: const ValueKey(8),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 65, color: Color(0xFF1E3F20)),
            const SizedBox(height: 20),
            const Text('الخلاصة والدرس المستفاد', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF9A7B2C))),
            const SizedBox(height: 20),
            _infoBadge('١. قدرة الله المطلقة على إحياء الموتى.'),
            _infoBadge('٢. خطورة التشديد وكثرة الجدال في أوامر الله.'),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: _startPresentation,
              icon: const Icon(Icons.replay, color: Colors.white),
              label: const Text('إعادة العرض', style: TextStyle(fontSize: 16, color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E3F20)),
            ),
          ],
        );
    }
  }

  Widget _ayahBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF2EFE9),
        borderRadius: BorderRadius.circular(16),
        border: const Border(right: BorderSide(color: Color(0xFFD4AF37), width: 4)),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E3F20), height: 1.7),
      ),
    );
  }

  Widget _infoBadge(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.6)),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 15, color: Color(0xFF2C2A25), fontWeight: FontWeight.bold),
      ),
    );
  }
}
