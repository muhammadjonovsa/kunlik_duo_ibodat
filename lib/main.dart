import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

// ====================== MODELS ======================
class Dua {
  final String id;
  final String arab;
  final String translit;
  final String uzbek;
  final String category;
  bool isFavorite;
  int readCount;

  Dua({
    required this.id,
    required this.arab,
    required this.translit,
    required this.uzbek,
    required this.category,
    this.isFavorite = false,
    this.readCount = 0,
  });
}

// ====================== PROVIDER ======================
class DuaProvider with ChangeNotifier {
  final List<Dua> _dualar = [
    Dua(
      id: "m1",
      arab: "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ",
      translit: "Asbahna wa asbahal-mulku lillaahi wal-hamdu lillaah",
      uzbek: "Tong otdik, mulk Allohga xos bo‘ldi, hamd Allohga",
      category: "ertalab",
    ),
    Dua(
      id: "m2",
      arab: "اللَّهُمَّ بِكَ أَصْبَحْنَا وَبِكَ أَمْسَيْنَا",
      translit: "Allaahumma bika asbahnaa wa bika amsaynaa",
      uzbek: "Ey Allohim, Sen bilan tong otdik va Sen bilan kech qoldik",
      category: "ertalab",
    ),
    Dua(
      id: "e1",
      arab: "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ",
      translit: "Amsaynaa wa amsal-mulku lillaahi wal-hamdu lillaah",
      uzbek: "Kech qoldik, mulk Allohga xos bo‘ldi, hamd Allohga",
      category: "kechqurun",
    ),
    Dua(
      id: "m1",
      arab: "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ",
      translit: "Asbahna wa asbahal-mulku lillaahi wal-hamdu lillaah",
      uzbek: "Tong otdik, mulk Allohga xos bo‘ldi, hamd Allohga",
      category: "ertalab",
    ),
    Dua(
      id: "m2",
      arab: "اللَّهُمَّ بِكَ أَصْبَحْنَا وَبِكَ أَمْسَيْنَا",
      translit: "Allaahumma bika asbahnaa wa bika amsaynaa",
      uzbek: "Ey Allohim, Sen bilan tong otdik va Sen bilan kech qoldik",
      category: "ertalab",
    ),
    Dua(
      id: "m3",
      arab: "اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ",
      translit: "Allaahumma anta rabbii laa ilaaha illa anta",
      uzbek: "Ey Allohim, Sen Rabbimsan, Sendan boshqa iloh yo‘q",
      category: "ertalab",
    ),
    Dua(
      id: "m4",
      arab: "رَضِيتُ بِاللَّهِ رَبًّا",
      translit: "Radiitu billaahi rabbaa",
      uzbek: "Allohni Rabbim deb rozi bo‘ldim",
      category: "ertalab",
    ),
    Dua(
      id: "m5",
      arab: "اللَّهُمَّ عَافِنِي فِي بَدَنِي",
      translit: "Allaahumma ‘aafinii fii badanii",
      uzbek: "Ey Allohim, badanimga ofiyat ber",
      category: "ertalab",
    ),
    Dua(
      id: "m6",
      arab: "اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا",
      translit: "Allaahumma innii as’aluka ‘ilman naafi‘aa",
      uzbek: "Ey Allohim, foydali ilm so‘rayman",
      category: "ertalab",
    ),
    Dua(
      id: "m7",
      arab: "حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ",
      translit: "Hasbiyallaahu laa ilaaha illaa huwa",
      uzbek: "Menga Alloh kifoya, Undan boshqa iloh yo‘q",
      category: "ertalab",
    ),
    Dua(
      id: "m8",
      arab: "اللَّهُمَّ احْفَظْنِي مِنْ بَيْنِ يَدَيَّ",
      translit: "Allaahumma ihfaznii min bayni yadayya",
      uzbek: "Ey Allohim, meni har tomondan asra",
      category: "ertalab",
    ),
    Dua(
      id: "m9",
      arab: "بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ",
      translit: "Bismillaahil-lazii laa yadurrru",
      uzbek: "Allohning ismi bilan, U bilan hech narsa zarar yetkazmaydi",
      category: "ertalab",
    ),
    Dua(
      id: "m10",
      arab: "اللَّهُمَّ اجْعَلْ يَوْمِي هَذَا خَيْرًا",
      translit: "Allaahumma ij‘al yawmi haazaa khayraa",
      uzbek: "Ey Allohim, bugungi kunimni yaxshilik qil",
      category: "ertalab",
    ),

    Dua(
      id: "e1",
      arab: "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ",
      translit: "Amsaynaa wa amsal-mulku lillaahi wal-hamdu lillaah",
      uzbek: "Kech qoldik, mulk Allohga xos bo‘ldi, hamd Allohga",
      category: "kechqurun",
    ),
    Dua(
      id: "e2",
      arab: "اللَّهُمَّ بِكَ أَمْسَيْنَا",
      translit: "Allaahumma bika amsaynaa",
      uzbek: "Ey Allohim, Sen bilan kech qoldik",
      category: "kechqurun",
    ),
    Dua(
      id: "e3",
      arab: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْكُفْرِ",
      translit: "Allaahumma innii a‘uudhu bika minal-kufr",
      uzbek: "Ey Allohim, kufrdan Senga panoh so‘rayman",
      category: "kechqurun",
    ),
    Dua(
      id: "e4",
      arab: "اللَّهُمَّ احْفَظْنِي فِي نَوْمِي",
      translit: "Allaahumma ihfaznii fii nawmii",
      uzbek: "Ey Allohim, uyqumda meni asra",
      category: "kechqurun",
    ),
    Dua(
      id: "e5",
      arab: "بِاسْمِكَ رَبِّي وَضَعْتُ جَنْبِي",
      translit: "Bismika rabbii wada‘tu janbii",
      uzbek: "Ey Rabbim, Sening isming bilan yonboshladim",
      category: "kechqurun",
    ),
    Dua(
      id: "e6",
      arab: "اللَّهُمَّ اغْفِرْ لِي ذُنُوبِي",
      translit: "Allaahummaghfir lii dhunuubii",
      uzbek: "Ey Allohim, gunohlarimni mag‘firat qil",
      category: "kechqurun",
    ),
    Dua(
      id: "e7",
      arab: "اللَّهُمَّ إِنِّي أَسْلَمْتُ نَفْسِي إِلَيْكَ",
      translit: "Allaahumma innii aslamtu nafsii ilayk",
      uzbek: "Ey Allohim, jonimni Senga topshirdim",
      category: "kechqurun",
    ),
    Dua(
      id: "e8",
      arab: "اللَّهُمَّ قِنِي عَذَابَكَ",
      translit: "Allaahumma qinii ‘azaabak",
      uzbek: "Ey Allohim, azobingdan meni saqla",
      category: "kechqurun",
    ),
    Dua(
      id: "e9",
      arab: "سُبْحَانَ اللَّهِ",
      translit: "Subhaanallaah",
      uzbek: "Alloh pokdir",
      category: "kechqurun",
    ),
    Dua(
      id: "e10",
      arab: "الْحَمْدُ لِلَّهِ",
      translit: "Alhamdulillaah",
      uzbek: "Hamd Allohgadir",
      category: "kechqurun",
    ),
    Dua(
      id: "m11",
      arab: "اللَّهُمَّ أَصْلِحْ لِي دِينِي",
      translit: "Allaahumma aslih lii diinii",
      uzbek: "Ey Allohim, dinimni isloh qil",
      category: "ertalab",
    ),
    Dua(
      id: "m12",
      arab: "اللَّهُمَّ أَصْلِحْ لِي دُنْيَايَ",
      translit: "Allaahumma aslih lii dunyaa-ya",
      uzbek: "Ey Allohim, dunyo ishlarimni isloh qil",
      category: "ertalab",
    ),
    Dua(
      id: "m13",
      arab: "اللَّهُمَّ أَصْلِحْ لِي آخِرَتِي",
      translit: "Allaahumma aslih lii aakhiratii",
      uzbek: "Ey Allohim, oxiratimni isloh qil",
      category: "ertalab",
    ),
    Dua(
      id: "m14",
      arab: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ",
      translit: "Allaahumma innii a‘uudhu bika minal-hamm",
      uzbek: "Ey Allohim, g‘am-tashvishdan Senga panoh so‘rayman",
      category: "ertalab",
    ),
    Dua(
      id: "m15",
      arab: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْكَسَلِ",
      translit: "Allaahumma innii a‘uudhu bika minal-kasal",
      uzbek: "Ey Allohim, dangasalikdan Senga panoh so‘rayman",
      category: "ertalab",
    ),
    Dua(
      id: "m16",
      arab: "اللَّهُمَّ إِنِّي أَسْأَلُكَ رِزْقًا طَيِّبًا",
      translit: "Allaahumma innii as’aluka rizqan tayyibaa",
      uzbek: "Ey Allohim, halol va pok rizq so‘rayman",
      category: "ertalab",
    ),
    Dua(
      id: "m17",
      arab: "يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ",
      translit: "Yaa Hayyu yaa Qayyuum bi-rahmatika astaghiith",
      uzbek: "Ey tirik va boqiy Zot, rahmating bilan yordam so‘rayman",
      category: "ertalab",
    ),
    Dua(
      id: "m18",
      arab: "اللَّهُمَّ لَا سَهْلَ إِلَّا مَا جَعَلْتَهُ سَهْلًا",
      translit: "Allaahumma laa sahla illaa maa ja‘altahu sahlā",
      uzbek: "Ey Allohim, Sen oson qilmagan narsa oson bo‘lmaydi",
      category: "ertalab",
    ),
    Dua(
      id: "m19",
      arab: "رَبِّ زِدْنِي عِلْمًا",
      translit: "Rabbi zidnii ‘ilmaa",
      uzbek: "Ey Rabbim, ilmimni ziyoda qil",
      category: "ertalab",
    ),
    Dua(
      id: "m20",
      arab: "اللَّهُمَّ بَارِكْ لِي فِي يَوْمِي",
      translit: "Allaahumma baarik lii fii yawmi",
      uzbek: "Ey Allohim, bugungi kunimga baraka ber",
      category: "ertalab",
    ),

    Dua(
      id: "e11",
      arab: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ عَذَابِ النَّارِ",
      translit: "Allaahumma innii a‘uudhu bika min ‘adhaabin-naar",
      uzbek: "Ey Allohim, do‘zax azobidan Senga panoh so‘rayman",
      category: "kechqurun",
    ),
    Dua(
      id: "e12",
      arab: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ فِتْنَةِ الْقَبْرِ",
      translit: "Allaahumma innii a‘uudhu bika min fitnatil-qabr",
      uzbek: "Ey Allohim, qabr fitnasidan Senga panoh so‘rayman",
      category: "kechqurun",
    ),
    Dua(
      id: "e13",
      arab: "اللَّهُمَّ أَحْيِنِي مَا كَانَتِ الْحَيَاةُ خَيْرًا لِي",
      translit: "Allaahumma ahyinii maa kaanatil-hayaatu khayran lii",
      uzbek: "Ey Allohim, hayot men uchun yaxshilik bo‘lsa, yashat",
      category: "kechqurun",
    ),
    Dua(
      id: "e14",
      arab: "اللَّهُمَّ تَوَفَّنِي إِذَا كَانَتِ الْوَفَاةُ خَيْرًا لِي",
      translit: "Allaahumma tawaffanii idhaa kaanatil-wafaatu khayran lii",
      uzbek: "Ey Allohim, vafot men uchun yaxshilik bo‘lsa, jonimni ol",
      category: "kechqurun",
    ),
    Dua(
      id: "e15",
      arab: "اللَّهُمَّ إِنِّي أَسْأَلُكَ الْجَنَّةَ",
      translit: "Allaahumma innii as’alukal-jannah",
      uzbek: "Ey Allohim, jannatni so‘rayman",
      category: "kechqurun",
    ),
    Dua(
      id: "e16",
      arab: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ النَّارِ",
      translit: "Allaahumma innii a‘uudhu bika minan-naar",
      uzbek: "Ey Allohim, do‘zaxdan Senga panoh so‘rayman",
      category: "kechqurun",
    ),
    Dua(
      id: "e17",
      arab: "اللَّهُمَّ اخْتِمْ لَنَا بِخَيْرٍ",
      translit: "Allaahumma ikhtim lanaa bikhayr",
      uzbek: "Ey Allohim, oxiratimizni yaxshilik bilan yakunla",
      category: "kechqurun",
    ),
    Dua(
      id: "e18",
      arab: "اللَّهُمَّ ارْحَمْنِي بِرَحْمَتِكَ",
      translit: "Allaahummarhamnii bi-rahmatik",
      uzbek: "Ey Allohim, rahmating bilan menga rahm qil",
      category: "kechqurun",
    ),
    Dua(
      id: "e19",
      arab: "أَسْتَغْفِرُ اللَّهَ",
      translit: "Astaghfirullaah",
      uzbek: "Allohdan mag‘firat so‘rayman",
      category: "kechqurun",
    ),
    Dua(
      id: "e20",
      arab: "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ",
      translit: "Allaahumma salli ‘alaa Muhammad",
      uzbek: "Ey Allohim, Muhammad ﷺ ga salovat ayla",
      category: "kechqurun",
    ),
    Dua(
      id: "n1",
      arab: "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ",
      translit: "Subhaanallaahi wa bihamdih",
      uzbek: "Alloh pokdir, Unga hamd bo‘lsin",
      category: "namozdan_keyin",
    ),
    Dua(
      id: "s1",
      arab: "بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا",
      translit: "Bismika Allaahumma amuutu wa ahya",
      uzbek: "Sening noming bilan ey Allohim, o‘laman va tirilaman",
      category: "uyqu_oldidan",
    ),
    // Qo‘shimcha duolar qo‘shish mumkin...
  ];

  List<Dua> get duolar => List.unmodifiable(_dualar);

  Dua getRandomDua() {
    return _dualar[Random().nextInt(_dualar.length)];
  }

  void toggleFavorite(String id) {
    final index = _dualar.indexWhere((d) => d.id == id);
    if (index != -1) {
      _dualar[index].isFavorite = !_dualar[index].isFavorite;
      notifyListeners();
    }
  }

  void markAsRead(String id) {
    final index = _dualar.indexWhere((d) => d.id == id);
    if (index != -1) {
      _dualar[index].readCount++;
      notifyListeners();
    }
  }

  List<Dua> get favorites => _dualar.where((d) => d.isFavorite).toList();

  List<String> get categories => _dualar.map((d) => d.category).toSet().toList();

  List<Dua> getByCategory(String category) {
    return _dualar.where((d) => d.category == category).toList();
  }
}

// ====================== MAIN APP ======================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DuaProvider(),
      child: MaterialApp(
        title: 'Kunlik Duo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.teal,
          scaffoldBackgroundColor: Colors.grey[50],
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            color: Colors.white,
          ),
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

// ====================== SCREENS ======================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const TodayDuaScreen(),
    const CategoriesScreen(),
    const FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Bosh'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Kategoriyalar'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Sevimlilar'),
        ],
      ),
    );
  }
}

class TodayDuaScreen extends StatelessWidget {
  const TodayDuaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DuaProvider>();
    final duo = provider.getRandomDua();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          pinned: true,
          expandedHeight: 140,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text("Kunlik Duo"),
            centerTitle: true,
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Bugungi duo",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
                DuaDetailedCard(duo: duo),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class DuaDetailedCard extends StatelessWidget {
  final Dua duo;

  const DuaDetailedCard({super.key, required this.duo});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
        child: Column(
          children: [
            Text(
              duo.arab,
              style: GoogleFonts.amiri(fontSize: 34, height: 1.5),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              duo.translit,
              style: const TextStyle(
                fontSize: 16.5,
                fontStyle: FontStyle.italic,
                color: Colors.blueGrey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              duo.uzbek,
              style: const TextStyle(fontSize: 17, height: 1.45),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            Consumer<DuaProvider>(
              builder: (context, provider, _) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ActionButton(
                    icon: duo.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: duo.isFavorite ? Colors.red : Colors.grey,
                    label: duo.isFavorite ? "Sevimlidan chiqarish" : "Sevimlilarga",
                    onPressed: () => provider.toggleFavorite(duo.id),
                  ),
                  _ActionButton(
                    icon: Icons.visibility,
                    label: "${duo.readCount} marta o‘qilgan",
                    onPressed: () {
                      provider.markAsRead(duo.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("O‘qildi deb belgilandi")),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final String label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: color ?? Theme.of(context).primaryColor),
          iconSize: 32,
          onPressed: onPressed,
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DuaProvider>();
    final categories = provider.categories;

    return Scaffold(
      appBar: AppBar(title: const Text("Kategoriyalar")),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final count = provider.getByCategory(cat).length;

          return ListTile(
            leading: const Icon(Icons.category_outlined),
            title: Text(cat.replaceAll("_", " ").toUpperCase()),
            trailing: Text("$count ta"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryDetailScreen(category: cat),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class CategoryDetailScreen extends StatelessWidget {
  final String category;

  const CategoryDetailScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DuaProvider>();
    final duolar = provider.getByCategory(category);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.replaceAll("_", " ").toUpperCase()),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: duolar.length,
        itemBuilder: (context, index) {
          final duo = duolar[index];
          return ListTile(
            title: Text(
              duo.arab,
              style: GoogleFonts.amiri(fontSize: 22),
              textDirection: TextDirection.rtl,
            ),
            subtitle: Text(duo.uzbek),
            trailing: Icon(
              duo.isFavorite ? Icons.favorite : null,
              color: Colors.red,
            ),
          );
        },
      ),
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DuaProvider>();
    final favorites = provider.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Sevimli duolar")),
      body: favorites.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text("Hozircha sevimli duo yo‘q", style: TextStyle(fontSize: 18)),
          ],
        ),
      )
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final duo = favorites[index];
          return ListTile(
            title: Text(
              duo.arab,
              style: GoogleFonts.amiri(fontSize: 21),
              textDirection: TextDirection.rtl,
            ),
            subtitle: Text(duo.uzbek),
            trailing: const Icon(Icons.favorite, color: Colors.red),
          );
        },
      ),
    );
  }
}