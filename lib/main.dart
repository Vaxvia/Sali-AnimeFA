import 'package:flutter/material.dart';

void main() => runApp(const AnimeApp());

class AnimeApp extends StatelessWidget {
  const AnimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AnimeFa',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090A10),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
          brightness: Brightness.dark,
        ),
        fontFamily: 'sans',
      ),
      home: const HomePage(),
    );
  }
}

class Anime {
  final String title, subtitle, genre, image;
  final double rating;
  const Anime(this.title, this.subtitle, this.genre, this.image, this.rating);
}

const animes = [
  Anime('نمونه انیمه ۱', 'Sample Anime One', 'اکشن • فانتزی',
      'https://picsum.photos/seed/anime1/600/900', 8.9),
  Anime('نمونه انیمه ۲', 'Sample Anime Two', 'ماجراجویی • کمدی',
      'https://picsum.photos/seed/anime2/600/900', 8.5),
  Anime('نمونه انیمه ۳', 'Sample Anime Three', 'درام • فانتزی',
      'https://picsum.photos/seed/anime3/600/900', 9.1),
  Anime('نمونه انیمه ۴', 'Sample Anime Four', 'ورزشی • درام',
      'https://picsum.photos/seed/anime4/600/900', 8.2),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: tab,
            children: [
              _home(),
              _search(),
              _manga(),
              _favorites(),
              _profile(),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          backgroundColor: const Color(0xFF10111A),
          indicatorColor: const Color(0x338B5CF6),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
            NavigationDestination(icon: Icon(Icons.search), label: 'جستجو'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'مانگا'),
            NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'ذخیره‌ها'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'حساب'),
          ],
        ),
      ),
    );
  }

  Widget _home() => CustomScrollView(
    slivers: [
      SliverToBoxAdapter(child: _header()),
      SliverToBoxAdapter(child: _hero()),
      SliverToBoxAdapter(child: _sectionTitle('ادامه تماشا')),
      SliverToBoxAdapter(child: _horizontalCards(animes.take(3).toList())),
      SliverToBoxAdapter(child: _sectionTitle('محبوب‌ترین‌ها')),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, i) => AnimeCard(anime: animes[i], onTap: () => _details(animes[i])),
            childCount: animes.length,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: .62, crossAxisSpacing: 12, mainAxisSpacing: 16,
          ),
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ],
  );

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
    child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('AnimeFa', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
        SizedBox(height: 2),
        Text('دنیای انیمه، همیشه همراه تو', style: TextStyle(color: Colors.white54)),
      ])),
      IconButton(onPressed: () => setState(() => tab = 1), icon: const Icon(Icons.search, size: 28)),
    ]),
  );

  Widget _hero() => Container(
    margin: const EdgeInsets.all(16),
    height: 220,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      image: const DecorationImage(
        image: NetworkImage('https://picsum.photos/seed/heroanime/1200/600'),
        fit: BoxFit.cover,
      ),
    ),
    child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [Colors.transparent, Color(0xEE090A10)]),
      ),
      child: const Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('پیشنهاد ویژه', style: TextStyle(color: Color(0xFFB794F4), fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text('یک ماجراجویی جدید شروع کن', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        SizedBox(height: 8),
        Text('زیرنویس فارسی • کیفیت بالا', style: TextStyle(color: Colors.white70)),
      ]),
    ),
  );

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
    child: Row(children: [
      Expanded(child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800))),
      const Text('مشاهده همه', style: TextStyle(color: Color(0xFFB794F4))),
    ]),
  );

  Widget _horizontalCards(List<Anime> list) => SizedBox(
    height: 205,
    child: ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.horizontal,
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (_, i) => SizedBox(width: 145, child: AnimeCard(anime: list[i], onTap: () => _details(list[i]))),
    ),
  );

  Widget _search() => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(children: [
      TextField(
        controller: search,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'نام انیمه را جستجو کن...',
          prefixIcon: const Icon(Icons.search),
          filled: true, fillColor: const Color(0xFF151722),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        ),
      ),
      const SizedBox(height: 20),
      Expanded(child: GridView.builder(
        itemCount: animes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: .62, crossAxisSpacing: 12, mainAxisSpacing: 16,
        ),
        itemBuilder: (_, i) => AnimeCard(anime: animes[i], onTap: () => _details(animes[i])),
      )),
    ]),
  );

  Widget _manga() => CustomScrollView(
    slivers: [
      const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('مانگا', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            SizedBox(height: 4),
            Text('مطالعه آثار دارای مجوز، با رابط فارسی', style: TextStyle(color: Colors.white54)),
          ]),
        ),
      ),
      SliverToBoxAdapter(child: _sectionTitle('مانگاهای محبوب')),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, i) => MangaCard(
              title: ['نمونه مانگا ۱','نمونه مانگا ۲','نمونه مانگا ۳','نمونه مانگا ۴'][i],
              image: 'https://picsum.photos/seed/manga${i+1}/600/900',
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => MangaPage(title: 'نمونه مانگا ${i+1}'),
              )),
            ),
            childCount: 4,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: .62, crossAxisSpacing: 12, mainAxisSpacing: 16,
          ),
        ),
      ),
      SliverToBoxAdapter(child: _sectionTitle('به‌زودی')),
      SliverList(
        delegate: SliverChildBuilderDelegate(
          (_, i) => ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network('https://picsum.photos/seed/upcoming$i/120/160',
                width: 52, height: 68, fit: BoxFit.cover),
            ),
            title: Text('اثر آینده ${i+1}'),
            subtitle: const Text('تاریخ انتشار رسمی • اطلاعات و مانگای مرتبط'),
            trailing: const Icon(Icons.notifications_none),
          ),
          childCount: 3,
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ],
  );

  Widget _favorites() => const Center(child: Text('هنوز انیمه‌ای ذخیره نکرده‌ای.', style: TextStyle(color: Colors.white60)));

  Widget _profile() => ListView(padding: const EdgeInsets.all(20), children: const [
    CircleAvatar(radius: 42, child: Icon(Icons.person, size: 44)),
    SizedBox(height: 14),
    Center(child: Text('حساب کاربری', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
    SizedBox(height: 28),
    ListTile(leading: Icon(Icons.history), title: Text('تاریخچه تماشا'), trailing: Icon(Icons.chevron_left)),
    ListTile(leading: Icon(Icons.language), title: Text('زبان زیرنویس'), trailing: Text('فارسی')),
    ListTile(leading: Icon(Icons.settings), title: Text('تنظیمات'), trailing: Icon(Icons.chevron_left)),
  ]);

  void _details(Anime anime) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsPage(anime: anime)));
  }
}

class AnimeCard extends StatelessWidget {
  final Anime anime; final VoidCallback onTap;
  const AnimeCard({super.key, required this.anime, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(fit: StackFit.expand, children: [
          Image.network(anime.image, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: Colors.white10, child: const Icon(Icons.movie, size: 42))),
          Positioned(top: 8, right: 8, child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)),
            child: Text('★ ${anime.rating}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          )),
        ]),
      )),
      const SizedBox(height: 7),
      Text(anime.title, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.bold)),
      Text(anime.genre, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 11, color: Colors.white54)),
    ]),
  );
}

class DetailsPage extends StatelessWidget {
  final Anime anime;
  const DetailsPage({super.key, required this.anime});

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(expandedHeight: 300, pinned: true,
          flexibleSpace: FlexibleSpaceBar(background: Image.network(anime.image, fit: BoxFit.cover))),
        SliverPadding(padding: const EdgeInsets.all(20), sliver: SliverList(delegate: SliverChildListDelegate([
          Text(anime.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text('${anime.genre}  •  ★ ${anime.rating}', style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 18),
          const Text('این بخش برای توضیحات، اطلاعات سازندگان و جزئیات انیمه در نظر گرفته شده است.',
            style: TextStyle(height: 1.7, color: Colors.white70)),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlayerPage())),
            icon: const Icon(Icons.play_arrow), label: const Text('پخش قسمت اول'),
            style: FilledButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
          const SizedBox(height: 28),
          const Text('قسمت‌ها', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...List.generate(6, (i) => Card(
            color: const Color(0xFF151722),
            child: ListTile(
              leading: CircleAvatar(child: Text('${i+1}')),
              title: Text('قسمت ${i+1}'),
              subtitle: const Text('زیرنویس فارسی • HD'),
              trailing: const Icon(Icons.play_circle_outline),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlayerPage())),
            ),
          )),
        ]))),
      ]),
    ),
  );
}

class PlayerPage extends StatelessWidget {
  const PlayerPage({super.key});
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('پخش انیمه')),
      body: Column(children: [
        AspectRatio(aspectRatio: 16/9, child: Container(
          color: Colors.black, child: const Center(child: Icon(Icons.play_circle_fill, size: 72, color: Colors.white70)),
        )),
        const ListTile(title: Text('قسمت ۱'), subtitle: Text('کیفیت: 1080p  •  زیرنویس: فارسی')),
        Padding(padding: const EdgeInsets.all(16), child: Row(children: [
          Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.closed_caption), label: const Text('زیرنویس'))),
          const SizedBox(width: 12),
          Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.high_quality), label: const Text('کیفیت'))),
        ])),
      ]),
    ),
  );
}


class MangaCard extends StatelessWidget {
  final String title, image; final VoidCallback onTap;
  const MangaCard({super.key, required this.title, required this.image, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(image, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(color: Colors.white10, child: const Icon(Icons.menu_book, size: 42))),
      )),
      const SizedBox(height: 7),
      Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.bold)),
      const Text('مانگا • فارسی', style: TextStyle(fontSize: 11, color: Colors.white54)),
    ]),
  );
}

class MangaPage extends StatelessWidget {
  final String title;
  const MangaPage({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network('https://picsum.photos/seed/mangadetail/1000/500',
              height: 210, fit: BoxFit.cover),
          ),
          const SizedBox(height: 18),
          Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          const Text('مانگای دارای مجوز • مطالعه فارسی • فصل‌های منتشرشده',
            style: TextStyle(color: Colors.white60)),
          const SizedBox(height: 24),
          const Text('فصل‌ها', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...List.generate(8, (i) => Card(
            color: const Color(0xFF151722),
            child: ListTile(
              leading: CircleAvatar(child: Text('${i+1}')),
              title: Text('فصل ${i+1}'),
              subtitle: const Text('ترجمه فارسی • مطالعه آنلاین'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {},
            ),
          )),
        ],
      ),
    ),
  );
}
