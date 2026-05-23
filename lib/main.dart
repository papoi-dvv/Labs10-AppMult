import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const MaxPremiumApp());
}

class MaxPremiumApp extends StatelessWidget {
  const MaxPremiumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MAX Premium UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
        textTheme: ThemeData.dark().textTheme.apply(
              fontFamily: 'Inter',
              bodyColor: Colors.white,
              displayColor: Colors.white,
            ),
        colorScheme: const ColorScheme.dark(
          primary: AppColors.maxBlue,
          secondary: AppColors.maxPurple,
          surface: AppColors.card,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class AppColors {
  static const background = Color(0xFF03040A);
  static const background2 = Color(0xFF080915);
  static const card = Color(0xFF10121F);
  static const maxBlue = Color(0xFF00A8FF);
  static const maxCyan = Color(0xFF00F5FF);
  static const maxPurple = Color(0xFF5B2DFF);
  static const maxViolet = Color(0xFF7B3CFF);
}

class Assets {
  static const logo = 'assets/images/logo/logo-max.png';
  static const avatar = 'assets/images/avatar-person/avatar.png';

  static const banner1 = 'assets/images/banner/godzillabanner1.jpg';
  static const banner2 = 'assets/images/banner/godzillabanner2.jpg';

  static const hbo = 'assets/images/icons/HBO.png';
  static const dc = 'assets/images/icons/DC.png';
  static const wb = 'assets/images/icons/WB.png';
  static const discovery = 'assets/images/icons/Discovery.png';
  static const cn = 'assets/images/icons/CN.png';

  static const oldKnives = 'assets/images/posters/alltheoldknives.png';
  static const shinGodzilla = 'assets/images/posters/godzillashin.jpg';
  static const ironman = 'assets/images/posters/ironman.jpg';
  static const jaws = 'assets/images/posters/jaws2.jpg';
  static const minions = 'assets/images/posters/minions.jpg';
}

class Movie {
  final String title;
  final String poster;       // asset local (puede estar vacío si se usa posterUrl)
  final String? posterUrl;   // URL de red (TMDB, etc.)
  final String tag;
  final String meta;
  final double progress;

  const Movie({
    required this.title,
    this.poster = '',
    this.posterUrl,
    required this.tag,
    required this.meta,
    this.progress = 0,
  });
}

const List<Movie> trending = [
  Movie(
    title: 'Godzilla Shin',
    poster: Assets.shinGodzilla,
    tag: 'TOP 1',
    meta: 'Kaiju • 4K UHD',
    progress: 0.72,
  ),
  Movie(
    title: 'Iron Man',
    poster: Assets.ironman,
    tag: 'MARVEL',
    meta: 'Acción • HD',
    progress: 0.46,
  ),
  Movie(
    title: 'Jaws 2',
    poster: Assets.jaws,
    tag: 'CLÁSICO',
    meta: 'Terror • Suspenso',
    progress: 0.32,
  ),
  Movie(
    title: 'Minions',
    poster: Assets.minions,
    tag: 'FAMILIAR',
    meta: 'Animación • Comedia',
    progress: 0.58,
  ),
  Movie(
    title: 'All The Old Knives',
    poster: Assets.oldKnives,
    tag: 'DRAMA',
    meta: 'Thriller • Espías',
    progress: 0.22,
  ),
];

const List<Movie> kaijuWorld = [
  Movie(
    title: 'Godzilla Shin',
    poster: Assets.shinGodzilla,
    tag: 'KAIJU',
    meta: 'Japón • Monstruos',
  ),
  Movie(
    title: 'Jaws 2',
    poster: Assets.jaws,
    tag: 'CRIATURA',
    meta: 'Océano • Suspenso',
  ),
  Movie(
    title: 'Iron Man',
    poster: Assets.ironman,
    tag: 'HÉROE',
    meta: 'Tecnología • Acción',
  ),
  Movie(
    title: 'Minions',
    poster: Assets.minions,
    tag: 'HUB CN',
    meta: 'Diversión • Kids',
  ),
  Movie(
    title: 'All The Old Knives',
    poster: Assets.oldKnives,
    tag: 'MAX',
    meta: 'Original • Thriller',
  ),
];

const List<Movie> maxOriginals = [
  Movie(
    title: 'All The Old Knives',
    poster: Assets.oldKnives,
    tag: 'ORIGINAL',
    meta: 'Max Original',
  ),
  Movie(
    title: 'Iron Man',
    poster: Assets.ironman,
    tag: 'DESTACADO',
    meta: 'Acción Premium',
  ),
  Movie(
    title: 'Godzilla Shin',
    poster: Assets.shinGodzilla,
    tag: '4K',
    meta: 'Cine Asiático',
  ),
  Movie(
    title: 'Jaws 2',
    poster: Assets.jaws,
    tag: 'RETRO',
    meta: 'Clásicos',
  ),
  Movie(
    title: 'Minions',
    poster: Assets.minions,
    tag: 'KIDS',
    meta: 'Para todos',
  ),
];

// ── Catálogo extendido con posters de TMDB ───────────────────────────────────
const _tmdb = 'https://image.tmdb.org/t/p/w500';

const List<Movie> accionAventura = [
  Movie(
    title: 'The Dark Knight',
    posterUrl: '$_tmdb/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
    tag: 'DC',
    meta: 'Acción • Crimen',
  ),
  Movie(
    title: 'Mad Max: Fury Road',
    posterUrl: '$_tmdb/8tZYtuWezp8JbcsvHYO0O46tFbo.jpg',
    tag: 'WB',
    meta: 'Acción • Distopía',
  ),
  Movie(
    title: 'Top Gun: Maverick',
    posterUrl: '$_tmdb/62HCnUTziyWcpDaBO2i1DX17ljH.jpg',
    tag: 'ACCIÓN',
    meta: 'Drama • Pilotos',
  ),
  Movie(
    title: 'Mission: Impossible',
    posterUrl: '$_tmdb/qHRxi4HGS3OgJOUSfXZMQenBhiz.jpg',
    tag: 'ESPÍAS',
    meta: 'Espionaje • Thriller',
  ),
  Movie(
    title: 'John Wick',
    posterUrl: '$_tmdb/fZPSd91yGE9fCcCe6OoQr6E3Bev.jpg',
    tag: 'HD',
    meta: 'Acción • Neo-noir',
  ),
  Movie(
    title: 'The Matrix',
    posterUrl: '$_tmdb/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
    tag: 'WB',
    meta: 'Sci-Fi • Cyberpunk',
  ),
];

const List<Movie> scienceFiction = [
  Movie(
    title: 'Interstellar',
    posterUrl: '$_tmdb/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    tag: '4K UHD',
    meta: 'Ciencia Ficción',
  ),
  Movie(
    title: 'Arrival',
    posterUrl: '$_tmdb/x2FJsf1ElAgr63Y3PNPtJrcmpoe.jpg',
    tag: 'SCI-FI',
    meta: 'Drama • Extraterrestres',
  ),
  Movie(
    title: 'Blade Runner 2049',
    posterUrl: '$_tmdb/gajva2L0rPYkEWjzgFlBXCAVBE5.jpg',
    tag: 'CULTO',
    meta: 'Distopía • Noir',
  ),
  Movie(
    title: 'Dune',
    posterUrl: '$_tmdb/d5NXSklXo0qyIYkgV94XAgMIckC.jpg',
    tag: '4K',
    meta: 'Épica • Sci-Fi',
  ),
  Movie(
    title: 'The Martian',
    posterUrl: '$_tmdb/5BHuvQ6p9kfc091Z8RiFNhCwL4b.jpg',
    tag: 'DRAMA',
    meta: 'Supervivencia',
  ),
  Movie(
    title: 'Gravity',
    posterUrl: '$_tmdb/kZ2nZw8D681aphje8NKPhqBoj9o.jpg',
    tag: 'WB',
    meta: 'Thriller Espacial',
  ),
];

const List<Movie> clasicosHBO = [
  Movie(
    title: 'The Godfather',
    posterUrl: '$_tmdb/3bhkrj58Vtu7enYsLegHnDmni2.jpg',
    tag: 'HBO',
    meta: 'Drama • Crimen',
  ),
  Movie(
    title: 'Schindler\'s List',
    posterUrl: '$_tmdb/sF1U4EUQS8YHUYjNl3pMGNIQyr0.jpg',
    tag: 'CLÁSICO',
    meta: 'Drama • Historia',
  ),
  Movie(
    title: 'Pulp Fiction',
    posterUrl: '$_tmdb/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
    tag: 'CULTO',
    meta: 'Crimen • Thriller',
  ),
  Movie(
    title: 'Forrest Gump',
    posterUrl: '$_tmdb/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg',
    tag: 'DRAMA',
    meta: 'Drama • Comedia',
  ),
  Movie(
    title: 'The Shawshank Redemption',
    posterUrl: '$_tmdb/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg',
    tag: 'HBO',
    meta: 'Drama • Carcelario',
  ),
  Movie(
    title: 'Goodfellas',
    posterUrl: '$_tmdb/aKuFiU82s5ISJpGZp7YkIr3kCUd.jpg',
    tag: 'WB',
    meta: 'Crimen • Mafia',
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() => _scrollOffset = _scrollController.offset);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool get isScrolled => _scrollOffset > 40;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(82),
        child: PremiumTopBar(isScrolled: isScrolled),
      ),
      body: Stack(
        children: [
          const AmbientBackground(),
          SingleChildScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeroShowcase(),
                SizedBox(height: 18),
                BrandHubs(),
                SizedBox(height: 34),
                FeaturedStrip(),
                SizedBox(height: 34),
                ContentCarousel(
                  title: 'Tendencias ahora',
                  subtitle: 'Lo más visto esta semana',
                  items: trending,
                ),
                ContentCarousel(
                  title: 'Universo Kaiju',
                  subtitle: 'Monstruos, destrucción y cine épico',
                  items: kaijuWorld,
                ),
                ContentCarousel(
                  title: 'Originales y destacados de Max',
                  subtitle: 'Selección premium para continuar viendo',
                  items: maxOriginals,
                ),
                ContentCarousel(
                  title: 'Acción & Aventura',
                  subtitle: 'Adrenalina pura, sin parar',
                  items: accionAventura,
                ),
                ContentCarousel(
                  title: 'Ciencia Ficción',
                  subtitle: 'El futuro en pantalla grande',
                  items: scienceFiction,
                ),
                ContentCarousel(
                  title: 'Clásicos HBO',
                  subtitle: 'Las obras que definieron el cine',
                  items: clasicosHBO,
                ),
                SizedBox(height: 70),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.25,
          colors: [
            Color(0x552D00FF),
            Color(0x222392FF),
            AppColors.background,
          ],
        ),
      ),
    );
  }
}

class PremiumTopBar extends StatelessWidget {
  final bool isScrolled;

  const PremiumTopBar({
    super.key,
    required this.isScrolled,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 720;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      decoration: BoxDecoration(
        color: isScrolled ? AppColors.background.withOpacity(0.88) : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: isScrolled ? Colors.white.withOpacity(0.08) : Colors.transparent,
          ),
        ),
      ),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: isScrolled ? 18 : 0,
            sigmaY: isScrolled ? 18 : 0,
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 34),
              child: Row(
                children: [
                  Image.asset(
                    Assets.logo,
                    width: isMobile ? 76 : 98,
                    errorBuilder: (_, __, ___) => const Text(
                      'MAX',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        fontSize: 26,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 34),
                  if (!isMobile) ...[
                    const NavItem(text: 'Inicio', active: true),
                    const NavItem(text: 'Series'),
                    const NavItem(text: 'Películas'),
                    const NavItem(text: 'HBO'),
                    const NavItem(text: 'Universo Kaiju'),
                  ],
                  const Spacer(),
                  const TopIcon(icon: Icons.search_rounded),
                  if (!isMobile) ...[
                    const SizedBox(width: 14),
                    const TopIcon(icon: Icons.notifications_none_rounded),
                  ],
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.maxCyan,
                          AppColors.maxPurple,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.maxCyan.withOpacity(0.25),
                          blurRadius: 18,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        Assets.avatar,
                        width: 38,
                        height: 38,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 38,
                          height: 38,
                          color: AppColors.maxBlue,
                          child: const Icon(Icons.person, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final String text;
  final bool active;

  const NavItem({
    super.key,
    required this.text,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 22),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: active ? FontWeight.w700 : FontWeight.w400,
          color: active ? Colors.white : Colors.white.withOpacity(0.68),
        ),
      ),
    );
  }
}

class TopIcon extends StatelessWidget {
  final IconData icon;

  const TopIcon({
    super.key,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return HoverScale(
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Icon(icon, color: Colors.white.withOpacity(0.88), size: 22),
      ),
    );
  }
}

class HeroShowcase extends StatefulWidget {
  const HeroShowcase({super.key});

  @override
  State<HeroShowcase> createState() => _HeroShowcaseState();
}

class _HeroShowcaseState extends State<HeroShowcase> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _page = 0;

  final List<String> banners = const [
    Assets.banner1,
    Assets.banner2,
  ];

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!_controller.hasClients) return;

      _page = (_page + 1) % banners.length;
      _controller.animateToPage(
        _page,
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeInOutCubic,
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double heroHeight = size.height * 0.82;
    if (heroHeight < 560) heroHeight = 560;

    final isMobile = size.width < 720;

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: banners.length,
            onPageChanged: (index) => setState(() => _page = index),
            itemBuilder: (_, index) {
              return AnimatedScale(
                scale: _page == index ? 1.03 : 1.0,
                duration: const Duration(seconds: 6),
                curve: Curves.easeOut,
                child: Image.asset(
                  banners[index],
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: Colors.black),
                ),
              );
            },
          ),

          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: [
                  Colors.transparent,
                  Color(0x7703040A),
                  Color(0xEE03040A),
                ],
              ),
            ),
          ),

          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x88000000),
                  Colors.transparent,
                  AppColors.background,
                ],
                stops: [0.0, 0.48, 1.0],
              ),
            ),
          ),

          Positioned(
            left: isMobile ? 18 : 48,
            right: isMobile ? 18 : 48,
            bottom: isMobile ? 54 : 74,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PremiumBadge(text: 'MAX ORIGINAL • ESTRENO EXCLUSIVO'),

                  const SizedBox(height: 16),

                  Text(
                    'GODZILLA\nREIGN',
                    style: TextStyle(
                      fontFamily: 'NotoSansJP',
                      fontSize: isMobile ? 48 : 76,
                      height: 0.9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -2,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: AppColors.maxCyan.withOpacity(0.7),
                          blurRadius: 28,
                          offset: const Offset(0, 0),
                        ),
                        const Shadow(
                          color: Colors.black,
                          blurRadius: 18,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    '2026 • 2h 15m • CIENCIA FICCIÓN • KAIJU • 4K UHD',
                    style: TextStyle(
                      fontFamily: 'OpenSansCondensed',
                      fontSize: isMobile ? 15 : 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.4,
                      color: Colors.white.withOpacity(0.82),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'El rey de los monstruos despierta una vez más. Cuando una antigua amenaza emerge desde las profundidades, la humanidad descubre que no está preparada para sobrevivir.',
                    maxLines: isMobile ? 3 : 4,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: isMobile ? 14 : 16,
                      height: 1.55,
                      color: Colors.white.withOpacity(0.76),
                    ),
                  ),

                  const SizedBox(height: 26),

                  Wrap(
                    spacing: 14,
                    runSpacing: 12,
                    children: [
                      PremiumButton(
                        text: 'REPRODUCIR',
                        icon: Icons.play_arrow_rounded,
                        filled: true,
                        onTap: () {},
                      ),
                      PremiumButton(
                        text: 'MI LISTA',
                        icon: Icons.add_rounded,
                        onTap: () {},
                      ),
                      PremiumButton(
                        text: 'DETALLES',
                        icon: Icons.info_outline_rounded,
                        compact: true,
                        onTap: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  Row(
                    children: List.generate(
                      banners.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 8),
                        width: _page == index ? 34 : 9,
                        height: 9,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: _page == index
                              ? AppColors.maxCyan
                              : Colors.white.withOpacity(0.35),
                        ),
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

class PremiumBadge extends StatelessWidget {
  final String text;

  const PremiumBadge({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.white.withOpacity(0.12)),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.3,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class PremiumButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool filled;
  final bool compact;
  final VoidCallback onTap;

  const PremiumButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
    this.filled = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return HoverScale(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 18 : 24,
            vertical: compact ? 13 : 16,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: filled ? Colors.white : Colors.white.withOpacity(0.08),
            border: Border.all(
              color: filled ? Colors.white : Colors.white.withOpacity(0.18),
            ),
            boxShadow: filled
                ? [
                    BoxShadow(
                      color: AppColors.maxCyan.withOpacity(0.25),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: filled ? Colors.black : Colors.white,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                text,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  letterSpacing: 1.1,
                  color: filled ? Colors.black : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BrandHubs extends StatelessWidget {
  const BrandHubs({super.key});

  static const brands = [
    BrandData(name: 'HBO', asset: Assets.hbo),
    BrandData(name: 'DC', asset: Assets.dc),
    BrandData(name: 'WB', asset: Assets.wb),
    BrandData(name: 'Discovery', asset: Assets.discovery),
    BrandData(name: 'CN', asset: Assets.cn),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Center(
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: brands.map((brand) => BrandHubCard(brand: brand)).toList(),
        ),
      ),
    );
  }
}

class BrandData {
  final String name;
  final String asset;

  const BrandData({
    required this.name,
    required this.asset,
  });
}

class BrandHubCard extends StatelessWidget {
  final BrandData brand;

  const BrandHubCard({
    super.key,
    required this.brand,
  });

  @override
  Widget build(BuildContext context) {
    return HoverScale(
      scale: 1.06,
      child: Container(
        width: 150,
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.13),
              Colors.white.withOpacity(0.035),
            ],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
          boxShadow: [
            BoxShadow(
              color: AppColors.maxPurple.withOpacity(0.16),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Image.asset(
          brand.asset,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Center(
            child: Text(
              brand.name,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w700,
                fontSize: 20,
                letterSpacing: 1.4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FeaturedStrip extends StatelessWidget {
  const FeaturedStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 780;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 18 : 34),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isMobile ? 18 : 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.maxPurple.withOpacity(0.45),
              AppColors.maxBlue.withOpacity(0.18),
              Colors.white.withOpacity(0.04),
            ],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
        ),
        child: isMobile
            ? const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StripInfo(),
                  SizedBox(height: 18),
                  StripPosters(),
                ],
              )
            : const Row(
                children: [
                  Expanded(child: StripInfo()),
                  SizedBox(width: 24),
                  StripPosters(),
                ],
              ),
      ),
    );
  }
}

class StripInfo extends StatelessWidget {
  const StripInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PremiumBadge(text: 'COLECCIÓN ESPECIAL'),
        SizedBox(height: 14),
        Text(
          'Todo tu universo Max en una sola experiencia',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w700,
            fontSize: 28,
            height: 1.08,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'HBO, DC, Warner Bros., Discovery y Cartoon Network con una interfaz más premium, visual y moderna.',
          style: TextStyle(
            fontFamily: 'Inter',
            color: Colors.white70,
            height: 1.45,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class StripPosters extends StatelessWidget {
  const StripPosters({super.key});

  @override
  Widget build(BuildContext context) {
    const posters = [
      Assets.shinGodzilla,
      Assets.ironman,
      Assets.jaws,
      Assets.minions,
    ];

    return SizedBox(
      width: 280,
      height: 150,
      child: Stack(
        children: List.generate(posters.length, (index) {
          return Positioned(
            left: index * 54,
            top: index.isEven ? 0 : 18,
            child: Transform.rotate(
              angle: (index - 1.5) * 0.055,
              child: Container(
                width: 92,
                height: 138,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black54,
                      blurRadius: 18,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    posters[index],
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class ContentCarousel extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Movie> items;

  const ContentCarousel({
    super.key,
    required this.title,
    required this.subtitle,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Padding(
      padding: EdgeInsets.only(
        left: isMobile ? 18 : 34,
        right: 0,
        bottom: 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: title, subtitle: subtitle),
          const SizedBox(height: 18),
          SizedBox(
            height: isMobile ? 276 : 320,
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(right: isMobile ? 18 : 34),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (_, index) {
                return MovieCard(
                  movie: items[index],
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.52),
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Ver todo',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              color: AppColors.maxCyan.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  final int index;

  const MovieCard({
    super.key,
    required this.movie,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    final width = isMobile ? 142.0 : 174.0;
    final height = isMobile ? 214.0 : 262.0;

    return HoverScale(
      scale: 1.055,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: AppColors.card,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.42),
                    blurRadius: 18,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _PosterImage(movie: movie),

                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.08),
                              Colors.transparent,
                              Colors.black.withOpacity(0.62),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.maxCyan,
                              AppColors.maxBlue,
                            ],
                          ),
                        ),
                        child: Text(
                          movie.tag,
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 12,
                      left: 12,
                      right: 12,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.play_circle_fill_rounded,
                            size: 28,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              movie.meta,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'OpenSansCondensed',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.1,
                                color: Colors.white.withOpacity(0.82),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (movie.progress > 0)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: LinearProgressIndicator(
                          value: movie.progress,
                          minHeight: 4,
                          backgroundColor: Colors.white.withOpacity(0.18),
                          color: AppColors.maxCyan,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              index == 0 ? 'Recomendado para ti' : 'Incluido con Max',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                color: Colors.white.withOpacity(0.48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Muestra el poster del movie: primero intenta URL de red, luego asset local.
class _PosterImage extends StatelessWidget {
  final Movie movie;
  const _PosterImage({required this.movie});

  static const _placeholder = Center(
    child: Icon(Icons.movie_creation_outlined, color: Colors.white38, size: 44),
  );

  @override
  Widget build(BuildContext context) {
    // Prioridad: URL de red > asset local > placeholder
    if (movie.posterUrl != null && movie.posterUrl!.isNotEmpty) {
      return Image.network(
        movie.posterUrl!,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return Container(
            color: AppColors.card,
            child: Center(
              child: CircularProgressIndicator(
                value: progress.expectedTotalBytes != null
                    ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                    : null,
                color: AppColors.maxCyan,
                strokeWidth: 2,
              ),
            ),
          );
        },
        errorBuilder: (_, __, ___) {
          // Si falla la red, intenta con asset
          if (movie.poster.isNotEmpty) {
            return Image.asset(movie.poster, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder);
          }
          return _placeholder;
        },
      );
    }

    if (movie.poster.isNotEmpty) {
      return Image.asset(
        movie.poster,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder,
      );
    }

    return _placeholder;
  }
}

class HoverScale extends StatefulWidget {
  final Widget child;
  final double scale;

  const HoverScale({
    super.key,
    required this.child,
    this.scale = 1.04,
  });

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedScale(
        scale: hovered ? widget.scale : 1,
        duration: const Duration(milliseconds: 190),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: hovered ? 0.96 : 1,
          duration: const Duration(milliseconds: 190),
          child: widget.child,
        ),
      ),
    );
  }
}