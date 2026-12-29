import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const String kSupabaseUrl = 'https://dzvizkcrqjoaxbgdjsat.supabase.co';
const String kSupabaseAnonKey =
    'sb_publishable_tuSSTfTibpT_du8l5du_lw_0J-60TmG';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: kSupabaseUrl, anonKey: kSupabaseAnonKey);
  runApp(const RentoraApp());
}

class RentoraTokens {
  static const bgCanvas = Color(0xFFFAF7F2);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceTint = Color(0xFFF7F2EB);
  static const ink = Color(0xFF231711);
  static const inkMuted = Color(0xFF6E5E55);
  static const border = Color(0xFFE7DDD2);
  static const accent = Color(0xFF3A2418);
  static const accentSoft = Color(0xFFEDE2D6);
  static const footerBg = Color(0xFF1D130E);
  static const star = Color(0xFFC58B3A);
  static const heroTint = Color(0xFFF4EAE0);
  static const successSoft = Color(0xFFE5F2E9);
  static const success = Color(0xFF2E7D4F);
  static const dangerSoft = Color(0xFFFCEAEA);
  static const danger = Color(0xFFB33A3A);
  static const warnSoft = Color(0xFFFBF1DE);
  static const warn = Color(0xFF9A6B1F);
}

TextTheme rentoraInterTextTheme() {
  final base = ThemeData.light().textTheme.apply(
    bodyColor: RentoraTokens.ink,
    displayColor: RentoraTokens.ink,
  );

  TextStyle? applyInter(TextStyle? style) {
    if (style == null) return null;
    return GoogleFonts.inter(textStyle: style);
  }

  return base.copyWith(
    displayLarge: applyInter(base.displayLarge),
    displayMedium: applyInter(base.displayMedium),
    displaySmall: applyInter(base.displaySmall),
    headlineLarge: applyInter(base.headlineLarge),
    headlineMedium: applyInter(base.headlineMedium),
    headlineSmall: applyInter(base.headlineSmall),
    titleLarge: applyInter(base.titleLarge),
    titleMedium: applyInter(base.titleMedium),
    titleSmall: applyInter(base.titleSmall),
    bodyLarge: applyInter(base.bodyLarge),
    bodyMedium: applyInter(base.bodyMedium),
    bodySmall: applyInter(base.bodySmall),
    labelLarge: applyInter(base.labelLarge),
    labelMedium: applyInter(base.labelMedium),
    labelSmall: applyInter(base.labelSmall),
  );
}

class RentoraApp extends StatelessWidget {
  const RentoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rentora — Fashion Accessories Rental',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: RentoraTokens.bgCanvas,
        textTheme: rentoraInterTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: RentoraTokens.accent,
          surface: RentoraTokens.surface,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const RoleSelectionScreen(),
        '/customer': (context) => const CustomerCatalogHub(),
        '/jewellery': (context) =>
        const CategoryCatalogScreen(categoryKey: 'jewellery'),
        '/clutches': (context) =>
        const CategoryCatalogScreen(categoryKey: 'clutches'),
        '/shoes': (context) =>
        const CategoryCatalogScreen(categoryKey: 'shoes'),
        '/shawls': (context) =>
        const CategoryCatalogScreen(categoryKey: 'shawls'),
        '/party': (context) =>
        const CategoryCatalogScreen(categoryKey: 'party'),
        '/owner/dashboard': (context) =>
        const OwnerDashboardScreen(),
        '/owner/add': (context) =>
        const RentoraAddNewItemScreen(),
      },
    );
  }
}

// ============================================================
// 1. ROLE SELECTION SCREEN
// ============================================================
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RentoraTokens.bgCanvas,
      body: Column(
        children: [
          _buildMinimalTopBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'THE RENTORA EDIT',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            letterSpacing: 1.8,
                            fontWeight: FontWeight.w600,
                            color: RentoraTokens.inkMuted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'How would you like to continue?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 32,
                            fontWeight: FontWeight.w500,
                            color: RentoraTokens.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Choose your role to browse rentals or list your own pieces.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13, color: RentoraTokens.inkMuted),
                        ),
                        const SizedBox(height: 24),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.maxWidth >= 640;
                            final customerCard = _RoleCard(
                              overline: 'FOR RENTERS',
                              title: 'Customer',
                              description:
                              'Explore jewellery, bridal clutches, shoes, and party wear for your next occasion.',
                              buttonLabel: 'Browse Collection →',
                              imageUrl:
                              'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?auto=format&fit=crop&w=900&q=80',
                              onTap: () =>
                                  Navigator.pushNamed(context, '/customer'),
                            );
                            final ownerCard = _RoleCard(
                              overline: 'FOR LISTERS',
                              title: 'Owner',
                              description:
                              'List a new accessory or outfit, set pricing, availability, and publish to Rentora.',
                              buttonLabel: 'Open Dashboard →',
                              imageUrl:
                              'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?auto=format&fit=crop&w=900&q=80',
                              onTap: () => Navigator.pushNamed(
                                  context, '/owner/dashboard'),
                            );
                            if (!isWide) {
                              return Column(
                                children: [
                                  customerCard,
                                  const SizedBox(height: 16),
                                  ownerCard,
                                ],
                              );
                            }
                            return Row(
                              children: [
                                Expanded(child: customerCard),
                                const SizedBox(width: 20),
                                Expanded(child: ownerCard),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildMinimalTopBar() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: RentoraTokens.bgCanvas,
        border: Border(bottom: BorderSide(color: RentoraTokens.border)),
      ),
      child: Row(
        children: [
          Text(
            'Rentora',
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: RentoraTokens.ink,
            ),
          ),
          const Spacer(),
          const Text(
            'Rent More, Own Less',
            style: TextStyle(fontSize: 11, color: RentoraTokens.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String overline;
  final String title;
  final String description;
  final String buttonLabel;
  final String imageUrl;
  final VoidCallback onTap;

  const _RoleCard({
    required this.overline,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RentoraTokens.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: RentoraTokens.accentSoft,
                alignment: Alignment.center,
                child: const Icon(Icons.checkroom,
                    size: 32, color: RentoraTokens.accent),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overline,
                  style: const TextStyle(
                    fontSize: 9,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w600,
                    color: RentoraTokens.inkMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: RentoraTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: RentoraTokens.inkMuted,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: RentoraTokens.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(buttonLabel,
                      style: const TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// 2. CUSTOMER CATALOG HUB
// ============================================================
class CustomerCatalogHub extends StatelessWidget {
  const CustomerCatalogHub({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      _HubEntry(
        label: 'THE JEWELLERY EDIT',
        title: 'Statement Jewellery',
        subtitle:
        'Discover kundan sets, chokers, and statement pieces for dinners, parties, and celebrations.',
        imageUrl:
        'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?auto=format&fit=crop&w=900&q=80',
        route: '/jewellery',
      ),
      _HubEntry(
        label: 'THE BRIDAL EDIT',
        title: 'Bridal Clutches & Potlis',
        subtitle:
        'Find embellished clutches, zardozi potlis, and wedding bags for Barat and Valima.',
        imageUrl:
        'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?auto=format&fit=crop&w=900&q=80',
        route: '/clutches',
      ),
      _HubEntry(
        label: 'THE ACCESSORIES EDIT',
        title: 'Shawls & Wraps',
        subtitle:
        'Browse elegant shawls and wraps for formal events, weddings, and special occasions.',
        imageUrl:
        'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=900&q=80',
        route: '/shawls',
      ),
      _HubEntry(
        label: 'THE PARTY EDIT',
        title: 'Party Wear Shoes',
        subtitle:
        'Discover heels, khussas, and party flats for dinners, parties, and celebrations.',
        imageUrl:
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=900&q=80',
        route: '/shoes',
      ),
      _HubEntry(
        label: 'THE PARTY EDIT',
        title: 'Party Wear',
        subtitle:
        'Discover suits and statement maxis for dinners, parties, and celebrations.',
        imageUrl:
        'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=900&q=80',
        route: '/party',
      ),
    ];

    return Scaffold(
      backgroundColor: RentoraTokens.bgCanvas,
      body: Column(
        children: [
          const _RentoraNavBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            style: const TextStyle(
                                fontSize: 12, color: RentoraTokens.inkMuted),
                            children: [
                              const TextSpan(text: 'Home  ›  '),
                              TextSpan(
                                text: 'Collections',
                                style: const TextStyle(
                                  color: RentoraTokens.ink,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final crossAxisCount =
                            constraints.maxWidth >= 760 ? 2 : 1;
                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: categories.length,
                              gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                                childAspectRatio:
                                crossAxisCount == 2 ? 1.7 : 1.9,
                              ),
                              itemBuilder: (context, index) {
                                final item = categories[index];
                                return InkWell(
                                  onTap: () =>
                                      Navigator.pushNamed(context, item.route),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: RentoraTokens.surface,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: RentoraTokens.border),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 5,
                                          child: Padding(
                                            padding: const EdgeInsets.all(14),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  item.label,
                                                  style: const TextStyle(
                                                    fontSize: 9,
                                                    letterSpacing: 1.2,
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                    RentoraTokens.inkMuted,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  item.title,
                                                  style: GoogleFonts
                                                      .playfairDisplay(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Flexible(
                                                  child: Text(
                                                    item.subtitle,
                                                    maxLines: 2,
                                                    overflow:
                                                    TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      color: RentoraTokens
                                                          .inkMuted,
                                                      height: 1.35,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                const Text(
                                                  'Explore collection →',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w600,
                                                    color: RentoraTokens.accent,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child: Image.network(
                                            item.imageUrl,
                                            fit: BoxFit.cover,
                                            height: double.infinity,
                                            errorBuilder: (_, _, _) =>
                                                Container(
                                                  color: RentoraTokens.accentSoft,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }
}

class _HubEntry {
  final String label;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String route;
  const _HubEntry({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.route,
  });
}

// ============================================================
// 3. REUSABLE NAVBAR & COMPACT FOOTER
// ============================================================
class _RentoraNavBar extends StatefulWidget {
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onRefresh;
  const _RentoraNavBar({this.onSearchChanged, this.onRefresh});

  @override
  State<_RentoraNavBar> createState() => _RentoraNavBarState();
}

class _RentoraNavBarState extends State<_RentoraNavBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: RentoraTokens.bgCanvas,
        border: Border(bottom: BorderSide(color: RentoraTokens.border)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back,
                size: 18, color: RentoraTokens.ink),
          ),
          const SizedBox(width: 4),
          Text(
            'Rentora',
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: RentoraTokens.ink,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: SizedBox(
                height: 34,
                child: TextField(
                  controller: _controller,
                  onChanged: (v) {
                    if (widget.onSearchChanged != null) {
                      widget.onSearchChanged!(v);
                    }
                    setState(() {});
                  },
                  style: const TextStyle(fontSize: 12),
                  decoration: InputDecoration(
                    hintText: 'Search items...',
                    hintStyle: const TextStyle(
                        fontSize: 12, color: RentoraTokens.inkMuted),
                    prefixIcon: const Icon(Icons.search,
                        size: 15, color: RentoraTokens.inkMuted),
                    filled: true,
                    fillColor: RentoraTokens.surface,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide:
                      const BorderSide(color: RentoraTokens.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide:
                      const BorderSide(color: RentoraTokens.border),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),
          if (widget.onRefresh != null)
            IconButton(
              onPressed: widget.onRefresh,
              tooltip: 'Refresh',
              icon: const Icon(Icons.refresh,
                  size: 18, color: RentoraTokens.ink),
            ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none,
                size: 18, color: RentoraTokens.ink),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.shopping_bag_outlined,
              size: 18, color: RentoraTokens.ink),
          const SizedBox(width: 10),
          const Icon(Icons.account_circle_outlined,
              size: 18, color: RentoraTokens.ink),
        ],
      ),
    );
  }
}

Widget _buildFooter(BuildContext context) {
  return Container(
    width: double.infinity,
    color: RentoraTokens.footerBg,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Rentora',
              style: GoogleFonts.playfairDisplay(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Rent More , Own Less',
              style: TextStyle(color: Color(0xFFB8ACA2), fontSize: 10),
            ),
          ],
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'How it works',
            style: TextStyle(color: Color(0xFFE7DDD2), fontSize: 10),
          ),
        ),
      ],
    ),
  );
}

// ============================================================
// 4. CATEGORY CATALOG SCREEN (Supabase read)
// ============================================================
class CategoryCatalogScreen extends StatefulWidget {
  final String categoryKey;
  const CategoryCatalogScreen({super.key, required this.categoryKey});

  @override
  State<CategoryCatalogScreen> createState() => _CategoryCatalogScreenState();
}

class _CategoryCatalogScreenState extends State<CategoryCatalogScreen> {
  String _activePill = '';
  String _selectedSize = 'All sizes';
  final String _selectedSort = 'Sort by: Featured';
  String _searchQuery = '';
  DateTime? _selectedDate;
  final _minPriceController = TextEditingController();
  final _maxPriceController = TextEditingController();

  late _CatalogConfig _config;
  List<Map<String, dynamic>> _supabaseRows = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _config = _catalogConfigFor(widget.categoryKey);
    _activePill = _config.pills.first;
    _loadSupabaseItems();
  }

  Future<void> _loadSupabaseItems() async {
    setState(() => _loading = true);
    try {
      final data = await Supabase.instance.client
          .from('items')
          .select()
          .eq('status', 'Published')
          .order('created_at', ascending: false);
      if (!mounted) return;
      setState(() {
        _supabaseRows = List<Map<String, dynamic>>.from(data);
        _loading = false;
      });
    } catch (e) {
      debugPrint('LOAD ERROR: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RentoraTokens.bgCanvas,
      body: Column(
        children: [
          _RentoraNavBar(
            onSearchChanged: (v) => setState(() => _searchQuery = v.trim()),
            onRefresh: _loadSupabaseItems,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text.rich(
                              TextSpan(
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: RentoraTokens.inkMuted),
                                children: [
                                  const TextSpan(text: 'Home  ›  '),
                                  TextSpan(
                                    text: _config.breadcrumb,
                                    style: const TextStyle(
                                      color: RentoraTokens.ink,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            _buildHeroBanner(),
                            const SizedBox(height: 14),
                            _buildCategoryPills(),
                            const SizedBox(height: 16),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final isWide = constraints.maxWidth >= 820;
                                if (!isWide) {
                                  return Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _buildFilterSidebar(),
                                      const SizedBox(height: 16),
                                      _buildCollectionGrid(),
                                    ],
                                  );
                                }
                                return Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                        width: 200,
                                        child: _buildFilterSidebar()),
                                    const SizedBox(width: 20),
                                    Expanded(child: _buildCollectionGrid()),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _buildFooter(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: RentoraTokens.heroTint,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _config.heroOverline,
                    style: const TextStyle(
                      fontSize: 9,
                      letterSpacing: 1.4,
                      fontWeight: FontWeight.w600,
                      color: RentoraTokens.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Flexible(
                    child: Text(
                      _config.heroTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: RentoraTokens.ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Flexible(
                    child: Text(
                      _config.heroSubtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: RentoraTokens.inkMuted,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Row(
              children: _config.heroImages.map((url) {
                return Expanded(
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    height: double.infinity,
                    errorBuilder: (_, _, _) => Container(
                      color: RentoraTokens.accentSoft,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryPills() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: RentoraTokens.border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Text(
              'Categories',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 12),
            ..._config.pills.map((pill) {
              final selected = _activePill == pill;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: InkWell(
                  onTap: () => setState(() => _activePill = pill),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                    decoration: BoxDecoration(
                      color: selected
                          ? RentoraTokens.accent
                          : RentoraTokens.surfaceTint,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: selected
                            ? RentoraTokens.accent
                            : RentoraTokens.border,
                      ),
                    ),
                    child: Text(
                      pill,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: selected ? Colors.white : RentoraTokens.ink,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSidebar() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: RentoraTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Filters',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              InkWell(
                onTap: () {
                  setState(() {
                    _minPriceController.clear();
                    _maxPriceController.clear();
                    _selectedSize = 'All sizes';
                    _activePill = _config.pills.first;
                    _selectedDate = null;
                    _searchQuery = '';
                  });
                },
                child: const Text(
                  'Reset',
                  style:
                  TextStyle(fontSize: 10, color: RentoraTokens.inkMuted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Delivery date',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          InkWell(
            onTap: () async {
              final now = DateTime.now();
              final picked = await showDatePicker(
                context: context,
                initialDate: _selectedDate ?? now,
                firstDate: now,
                lastDate: now.add(const Duration(days: 365)),
              );
              if (picked != null) {
                setState(() => _selectedDate = picked);
              }
            },
            borderRadius: BorderRadius.circular(6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: RentoraTokens.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: RentoraTokens.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      _selectedDate == null
                          ? 'Select a date'
                          : DateFormat('MMM d, yyyy').format(_selectedDate!),
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        color: _selectedDate == null
                            ? RentoraTokens.inkMuted
                            : RentoraTokens.ink,
                        fontWeight: _selectedDate == null
                            ? FontWeight.w400
                            : FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.calendar_today_outlined,
                      size: 13, color: RentoraTokens.inkMuted),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text('Size / Type',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          DropdownButtonFormField<String>(
            initialValue: _selectedSize,
            isExpanded: true,
            isDense: true,
            decoration: InputDecoration(
              filled: true,
              fillColor: RentoraTokens.surface,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: RentoraTokens.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: RentoraTokens.border),
              ),
            ),
            style: const TextStyle(fontSize: 10),
            items: const ['All sizes', 'XS', 'S', 'M', 'L', 'XL', 'Free Size']
                .map((s) => DropdownMenuItem(
              value: s,
              child: Text(s,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10)),
            ))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _selectedSize = v);
            },
          ),
          const SizedBox(height: 10),
          const Text('Price range (PKR)',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          Row(
            children: [
              Expanded(child: _smallInput('Min', _minPriceController)),
              const SizedBox(width: 6),
              Expanded(child: _smallInput('Max', _maxPriceController)),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() {}),
              style: ElevatedButton.styleFrom(
                backgroundColor: RentoraTokens.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 9),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child:
              const Text('Apply filters', style: TextStyle(fontSize: 11)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallInput(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontSize: 10),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
        const TextStyle(fontSize: 10, color: RentoraTokens.inkMuted),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: RentoraTokens.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: RentoraTokens.border),
        ),
      ),
    );
  }

  // Keep this mapping aligned with the Add New Item dropdown values.
  // Category + subcategory are the source of truth; title is only a fallback
  // for older rows that may have incomplete category data.
  bool _matchesCurrentCategory(Map<String, dynamic> d) {
    String norm(dynamic value) => (value ?? '')
        .toString()
        .trim()
        .toLowerCase()
        .replaceAll('&', 'and')
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .trim();

    final category = norm(d['category']);
    final subcategory = norm(d['subcategory']);
    final title = norm(d['title']);
    final sub = subcategory.isNotEmpty ? subcategory : title;

    switch (widget.categoryKey) {
      case 'jewellery':
        return category == 'accessories' &&
            const {'jewelry set', 'jewellery set', 'choker', 'earrings'}
                .contains(sub);
      case 'shawls':
        return category == 'accessories' && sub == 'shawls';
      case 'clutches':
        return category == 'accessories' &&
            const {'clutch', 'potli', 'bridal bag'}.contains(sub);
      case 'shoes':
        return category == 'accessories' &&
            const {'shoes', 'heels', 'khussa', 'flats'}.contains(sub);
      case 'party':
        return category == 'bridal dresses' || category == 'formal wear';
      default:
        return false;
    }
  }

  // FIXED: allows Supabase items to always show under the first pill unless matched
  bool _matchesActivePill(_CatalogProduct p) {
    final pill = _activePill.toLowerCase();
    if (pill.contains('all')) return true;
    final title = p.title.toLowerCase();
    final designer = p.designer.toLowerCase();
    final hay = '$title $designer';
    final isCustom = p.isCustom;

    // The first pill is the broad/default view. Other pills filter by
    // the selected subcategory/title without hiding newly published items.
    if (isCustom) {
      if (pill == _config.pills.first.toLowerCase()) return true;
      final normalizedPill = pill.replaceAll(RegExp(r'[^a-z0-9]'), '');
      final normalizedHay = hay.replaceAll(RegExp(r'[^a-z0-9]'), '');
      if (normalizedHay.contains(normalizedPill)) return true;
      if (pill.endsWith('s') &&
          normalizedHay.contains(pill.substring(0, pill.length - 1)
              .replaceAll(RegExp(r'[^a-z0-9]'), ''))) return true;
      return false;
    }

    switch (widget.categoryKey) {
      case 'jewellery':
        if (pill == 'statement') {
          return hay.contains('statement') ||
              hay.contains('emerald') ||
              hay.contains('choker') ||
              hay.contains('earring') ||
              hay.contains('kundan & pearl');
        }
        if (pill == 'jewellery') {
          return hay.contains('polki') ||
              hay.contains('antique gold') ||
              hay.contains('set') ||
              hay.contains('chandbali') ||
              hay.contains('kundan');
        }
        if (pill == 'bridal sets') {
          return hay.contains('heavy kundan') ||
              hay.contains('bridal') ||
              title == 'bridal';
        }
        return true;
      case 'clutches':
        if (pill == 'clutches') {
          return hay.contains('clutch') && !hay.contains('potli');
        }
        if (pill == 'potlis') {
          return hay.contains('potli');
        }
        if (pill == 'bridal bags') {
          return hay.contains('bridal') || hay.contains('kundan');
        }
        return true;
      case 'shoes':
        if (pill == 'flats') {
          return hay.contains('flat') ||
              hay.contains('chappal') ||
              hay.contains('khussa');
        }
        if (pill == 'heels') {
          return hay.contains('heel');
        }
        return true;
      case 'shawls':
        return true;
      case 'party':
        if (pill == 'casual wear') {
          return p.code == 'FP127' || p.code == 'FP171';
        }
        if (pill == 'party wear') {
          return p.code == 'FP126' || p.code == 'RP998' || p.code == 'FP174';
        }
        if (pill == 'bridal dresses') {
          return p.code == 'GA66';
        }
        return true;
      default:
        return true;
    }
  }

  bool _matchesSearch(_CatalogProduct p) {
    if (_searchQuery.isEmpty) return true;
    final q = _searchQuery.toLowerCase();
    return p.title.toLowerCase().contains(q) ||
        p.designer.toLowerCase().contains(q) ||
        p.code.toLowerCase().contains(q);
  }

  bool _matchesPrice(_CatalogProduct p) {
    final minStr = _minPriceController.text.replaceAll(RegExp(r'[^0-9]'), '');
    final maxStr = _maxPriceController.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (minStr.isEmpty && maxStr.isEmpty) return true;
    final digits = p.price.replaceAll(RegExp(r'[^0-9]'), '');
    final price = int.tryParse(digits) ?? 0;
    final min = int.tryParse(minStr) ?? 0;
    final max = int.tryParse(maxStr) ?? 999999999;
    return price >= min && price <= max;
  }

  bool _matchesSize(_CatalogProduct p) {
    if (_selectedSize == 'All sizes') return true;
    if (_selectedSize == 'Free Size') {
      return p.sizeLabel.toLowerCase().contains('free') ||
          p.sizeLabel.toLowerCase().contains('set') ||
          p.sizeLabel.toLowerCase().contains('pair');
    }
    return p.sizeLabel.toUpperCase() == _selectedSize.toUpperCase();
  }

  Widget _buildCollectionGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 6,
          children: [
            Text(
              _config.gridHeading,
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: RentoraTokens.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: RentoraTokens.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_selectedSort, style: const TextStyle(fontSize: 10)),
                  const SizedBox(width: 5),
                  const Icon(Icons.keyboard_arrow_down, size: 13),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (_loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: CircularProgressIndicator()),
          )
        else
          Builder(
            builder: (context) {
              final matched = _supabaseRows
                  .where((d) => _matchesCurrentCategory(d))
                  .toList();

              // FIXED: Map Supabase row to _CatalogProduct including image + isCustom
              final customProducts = matched.map((d) {
                final titleStr = d['title']?.toString() ?? 'NEW';
                final subStr = d['subcategory']?.toString() ?? 'Accessory';
                final rawPrice = d['price_per_day'];
                final priceNum = rawPrice is num
                    ? rawPrice.toDouble()
                    : double.tryParse('$rawPrice') ?? 0;
                final img = d['cover_image_url']?.toString() ?? '';

                // Build code from title (short)
                final code = titleStr.length > 8
                    ? titleStr.substring(0, 8).toUpperCase()
                    : titleStr.toUpperCase();

                return _CatalogProduct(
                  code: code,
                  sizeLabel: d['size']?.toString() ?? 'Free',
                  title: subStr, // used for pill matching
                  designer: titleStr, // actual title
                  subtitle: d['city']?.toString() ?? 'Lahore',
                  price: 'Rs. ${priceNum.toStringAsFixed(0)}',
                  imageUrl: img,
                  isRentedBadge: (d['status']?.toString() ?? '') == 'Rented',
                  isCustom: true, // <-- key for pill matching
                );
              }).toList();

              final combined = <_CatalogProduct>[
                ...customProducts,
                ..._config.products,
              ];

              final filtered = combined
                  .where((p) => _matchesActivePill(p))
                  .where(_matchesSearch)
                  .where(_matchesPrice)
                  .where(_matchesSize)
                  .toList();

              if (filtered.isEmpty) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  alignment: Alignment.center,
                  child: Text(
                    'No items match your filters.',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: RentoraTokens.inkMuted),
                  ),
                );
              }

              return LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 760
                      ? 3
                      : constraints.maxWidth >= 500
                      ? 2
                      : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filtered.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: crossAxisCount == 3 ? 0.72 : 0.82,
                    ),
                    itemBuilder: (context, index) =>
                        _ProductCard(product: filtered[index]),
                  );
                },
              );
            },
          ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  final _CatalogProduct product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: RentoraTokens.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                product.imageUrl.isEmpty
                    ? Container(
                  color: RentoraTokens.accentSoft,
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_outlined,
                      size: 22, color: RentoraTokens.inkMuted),
                )
                    : Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: RentoraTokens.accentSoft,
                    alignment: Alignment.center,
                    child: const Icon(Icons.image_outlined,
                        size: 22, color: RentoraTokens.inkMuted),
                  ),
                ),
                if (product.isRentedBadge)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.35),
                      alignment: Alignment.center,
                      child: Transform.rotate(
                        angle: -0.45,
                        child: Text(
                          'Rented',
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withOpacity(0.85),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        product.code,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 10, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: RentoraTokens.surfaceTint,
                        borderRadius: BorderRadius.circular(3),
                        border: Border.all(color: RentoraTokens.border),
                      ),
                      child: Text(
                        'Size ${product.sizeLabel}',
                        style: const TextStyle(
                            fontSize: 8, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  product.designer,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 10, color: RentoraTokens.inkMuted),
                ),
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 9, color: RentoraTokens.inkMuted),
                ),
                const SizedBox(height: 6),
                const Divider(height: 1, color: RentoraTokens.border),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'RENT',
                          style: TextStyle(
                            fontSize: 7,
                            letterSpacing: 0.6,
                            color: RentoraTokens.inkMuted,
                          ),
                        ),
                        Text(
                          product.price,
                          style: const TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const Text(
                      'View details →',
                      style:
                      TextStyle(fontSize: 9, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CatalogProduct {
  final String code;
  final String sizeLabel;
  final String title;
  final String designer;
  final String subtitle;
  final String price;
  final String imageUrl;
  final bool isRentedBadge;
  final bool isCustom;

  const _CatalogProduct({
    required this.code,
    required this.sizeLabel,
    required this.title,
    required this.designer,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    this.isRentedBadge = false,
    this.isCustom = false,
  });
}

class _CatalogConfig {
  final String breadcrumb;
  final String heroOverline;
  final String heroTitle;
  final String heroSubtitle;
  final List<String> heroImages;
  final List<String> pills;
  final String gridHeading;
  final List<_CatalogProduct> products;

  const _CatalogConfig({
    required this.breadcrumb,
    required this.heroOverline,
    required this.heroTitle,
    required this.heroSubtitle,
    required this.heroImages,
    required this.pills,
    required this.gridHeading,
    required this.products,
  });
}

_CatalogConfig _catalogConfigFor(String key) {
  switch (key) {
    case 'jewellery':
      return _CatalogConfig(
        breadcrumb: 'Statement Jewellery',
        heroOverline: 'THE JEWELLERY EDIT',
        heroTitle: 'Statement Jewellery',
        heroSubtitle:
        'Discover kundan sets, chokers, and statement pieces for dinners, parties, and celebrations.',
        heroImages: [
          'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?auto=format&fit=crop&w=600&q=80',
        ],
        pills: ['Statement', 'Jewellery', 'Bridal Sets'],
        gridHeading: 'Explore the jewellery collection',
        products: [
          _CatalogProduct(
            code: 'JW001',
            sizeLabel: 'Free',
            title: 'Statement',
            designer: 'Kundan & Pearl',
            subtitle: 'Lahore',
            price: 'Rs. 2,500',
            imageUrl:
            'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'JW002',
            sizeLabel: 'Free',
            title: 'Statement',
            designer: 'Polki Choker',
            subtitle: 'Karachi',
            price: 'Rs. 3,000',
            imageUrl:
            'https://images.unsplash.com/photo-1602751584552-8ba73aad10e1?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'JW003',
            sizeLabel: 'Set',
            title: 'Jewellery',
            designer: 'Antique Gold Set',
            subtitle: 'Islamabad',
            price: 'Rs. 4,000',
            imageUrl:
            'https://images.unsplash.com/photo-1617038220319-276d3cfab638?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'JW004',
            sizeLabel: 'Pair',
            title: 'Statement',
            designer: 'Chandbali Earrings',
            subtitle: 'Lahore',
            price: 'Rs. 1,500',
            imageUrl:
            'https://images.unsplash.com/photo-1630019852942-f89202989a59?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'JW005',
            sizeLabel: 'Free',
            title: 'Statement',
            designer: 'Emerald Choker',
            subtitle: 'Karachi',
            price: 'Rs. 3,200',
            imageUrl:
            'https://images.unsplash.com/photo-1598560917505-59a3ad559071?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'JW006',
            sizeLabel: 'Set',
            title: 'Bridal Sets',
            designer: 'Heavy Kundan Set',
            subtitle: 'Lahore',
            price: 'Rs. 5,500',
            imageUrl:
            'https://images.unsplash.com/photo-1601121141461-9d6647bca1ed?auto=format&fit=crop&w=700&q=80',
          ),
        ],
      );

    case 'clutches':
      return _CatalogConfig(
        breadcrumb: 'Bridal Bags',
        heroOverline: 'THE BRIDAL EDIT',
        heroTitle: 'Bridal Clutches & Potlis',
        heroSubtitle:
        'Find embellished clutches, zardozi potlis, and wedding bags for Barat and Valima.',
        heroImages: [
          'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=600&q=80',
        ],
        pills: ['Clutches', 'Potlis', 'Bridal Bags'],
        gridHeading: 'Explore the bridal collection',
        products: [
          _CatalogProduct(
            code: 'BB001',
            sizeLabel: 'Free',
            title: 'Clutches',
            designer: 'Pearl Clutch',
            subtitle: 'Lahore',
            price: 'Rs. 1,500',
            imageUrl:
            'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'BB002',
            sizeLabel: 'Free',
            title: 'Clutches',
            designer: 'Beaded Box Clutch',
            subtitle: 'Karachi',
            price: 'Rs. 2,500',
            imageUrl:
            'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'BB003',
            sizeLabel: 'Free',
            title: 'Clutches',
            designer: 'Zardozi Clutch',
            subtitle: 'Islamabad',
            price: 'Rs. 2,000',
            imageUrl:
            'https://images.unsplash.com/photo-1594223274512-ad4803739b7c?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'BB004',
            sizeLabel: 'Free',
            title: 'Potlis',
            designer: 'Velvet Potli',
            subtitle: 'Lahore',
            price: 'Rs. 1,500',
            imageUrl:
            'https://images.unsplash.com/photo-1591561954557-26941169b49e?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'BB005',
            sizeLabel: 'Free',
            title: 'Bridal Bags',
            designer: 'Kundan Potli',
            subtitle: 'Karachi',
            price: 'Rs. 3,000',
            imageUrl:
            'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'BB006',
            sizeLabel: 'Free',
            title: 'Bridal Bags',
            designer: 'Embroidered Bridal Bag',
            subtitle: 'Lahore',
            price: 'Rs. 3,000',
            imageUrl:
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=700&q=80',
            isRentedBadge: true,
          ),
        ],
      );

    case 'shoes':
      return _CatalogConfig(
        breadcrumb: 'Shoes',
        heroOverline: 'THE PARTY EDIT',
        heroTitle: 'Shoes',
        heroSubtitle:
        'Discover heels, khussas, and party flats for dinners, parties, and celebrations.',
        heroImages: [
          'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1515347619252-60a4bf4fff4f?auto=format&fit=crop&w=600&q=80',
        ],
        pills: ['Flats', 'Heels'],
        gridHeading: 'Explore the collection',
        products: [
          _CatalogProduct(
            code: 'SH001',
            sizeLabel: '36',
            title: 'Flats',
            designer: 'Embellished Chappal',
            subtitle: 'Lahore',
            price: 'Rs. 2,500',
            imageUrl:
            'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'SH002',
            sizeLabel: '36',
            title: 'Flats',
            designer: 'Embroidered Khussa',
            subtitle: 'Karachi',
            price: 'Rs. 3,700',
            imageUrl:
            'https://images.unsplash.com/photo-1515347619252-60a4bf4fff4f?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'SH003',
            sizeLabel: '36',
            title: 'Heels',
            designer: 'Bridal Heel',
            subtitle: 'Islamabad',
            price: 'Rs. 2,500',
            imageUrl:
            'https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'SH004',
            sizeLabel: '36',
            title: 'Heels',
            designer: 'Bow Heel',
            subtitle: 'Lahore',
            price: 'Rs. 2,000',
            imageUrl:
            'https://images.unsplash.com/photo-1560769629-975ec94e6a86?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'SH005',
            sizeLabel: '36',
            title: 'Flats',
            designer: 'Flat Sandal',
            subtitle: 'Karachi',
            price: 'Rs. 2,800',
            imageUrl:
            'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'SH006',
            sizeLabel: '36',
            title: 'Flats',
            designer: 'Embroidered Flats',
            subtitle: 'Lahore',
            price: 'Rs. 2,600',
            imageUrl:
            'https://images.unsplash.com/photo-1535043934128-cf0b28d52f95?auto=format&fit=crop&w=700&q=80',
          ),
        ],
      );

    case 'shawls':
      return _CatalogConfig(
        breadcrumb: 'Shawls & Wraps',
        heroOverline: 'THE ACCESSORIES EDIT',
        heroTitle: 'Shawls & Wraps',
        heroSubtitle:
        'Discover elegant shawls and wraps for weddings and special occasions.',
        heroImages: [
          'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1606760227091-3dd870d97f1d?auto=format&fit=crop&w=600&q=80',
        ],
        pills: ['All Shawls'],
        gridHeading: 'Explore the collection',
        products: const [],
      );

    case 'party':
    default:
      return _CatalogConfig(
        breadcrumb: 'Party Wear',
        heroOverline: 'THE PARTY EDIT',
        heroTitle: 'Party Wear',
        heroSubtitle:
        'Discover suits and statement maxis for dinners, parties, and celebrations.',
        heroImages: [
          'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80',
        ],
        pills: ['Casual Wear', 'Party Wear', 'Bridal Dresses'],
        gridHeading: 'Explore the collection',
        products: [
          _CatalogProduct(
            code: 'FP126',
            sizeLabel: 'M',
            title: 'Party Wear',
            designer: 'Designer not listed',
            subtitle: 'Lahore',
            price: 'Rs. 7,500',
            imageUrl:
            'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'RP998',
            sizeLabel: 'M',
            title: 'Party Wear',
            designer: 'Designer not listed',
            subtitle: 'Karachi',
            price: 'Rs. 3,750',
            imageUrl:
            'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'FP127',
            sizeLabel: 'M',
            title: 'Casual Wear',
            designer: 'Designer not listed',
            subtitle: 'Islamabad',
            price: 'Rs. 7,500',
            imageUrl:
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'FP174',
            sizeLabel: 'M',
            title: 'Party Wear',
            designer: 'Designer Maha',
            subtitle: 'Lahore',
            price: 'Rs. 10,000',
            imageUrl:
            'https://images.unsplash.com/photo-1566174053879-31528523f8ae?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'FP171',
            sizeLabel: 'M',
            title: 'Casual Wear',
            designer: 'Designer Abdul Aziz',
            subtitle: 'Karachi',
            price: 'Rs. 3,800',
            imageUrl:
            'https://images.unsplash.com/photo-1612336307429-8a898d10e223?auto=format&fit=crop&w=700&q=80',
          ),
          _CatalogProduct(
            code: 'GA66',
            sizeLabel: 'M',
            title: 'Bridal Dresses',
            designer: 'Designer Sanam and Maria',
            subtitle: 'Lahore',
            price: 'Rs. 5,000',
            imageUrl:
            'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=700&q=80',
          ),
        ],
      );
  }
}

// ============================================================
// 5. OWNER DASHBOARD (Supabase read/delete)
// ============================================================
class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({super.key});

  @override
  State<OwnerDashboardScreen> createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {
  List<Map<String, dynamic>> _listings = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadListings();
  }

  Future<void> _loadListings() async {
    try {
      final data = await Supabase.instance.client
          .from('items')
          .select()
          .order('created_at', ascending: false);
      if (!mounted) return;
      setState(() {
        _listings = List<Map<String, dynamic>>.from(data);
        _loading = false;
      });
    } catch (e) {
      debugPrint('OWNER LISTINGS LOAD ERROR: $e');
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not load owner listings: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RentoraTokens.bgCanvas,
      body: Column(
        children: [
          _buildTopBar(context),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 900;
                final content = SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildWelcomeBanner(context),
                        const SizedBox(height: 16),
                        _buildStatsRow(),
                        const SizedBox(height: 20),
                        _buildRecentRequests(),
                        const SizedBox(height: 20),
                        _buildMyListings(context),
                        const SizedBox(height: 20),
                        _buildActiveRentals(),
                        const SizedBox(height: 20),
                        _buildUpcomingReturns(),
                      ],
                    ),
                  ),
                );
                if (!wide) return content;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSidebar(context),
                    Expanded(child: content),
                  ],
                );
              },
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: RentoraTokens.surface,
        border: Border(bottom: BorderSide(color: RentoraTokens.border)),
      ),
      child: Row(
        children: [
          Text(
            'Rentora',
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              height: 32,
              constraints: const BoxConstraints(maxWidth: 300),
              decoration: BoxDecoration(
                color: RentoraTokens.bgCanvas,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RentoraTokens.border),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: const [
                  Icon(Icons.search, size: 14, color: RentoraTokens.inkMuted),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text('Search...',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 11, color: RentoraTokens.inkMuted)),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          const Icon(Icons.notifications_none,
              size: 18, color: RentoraTokens.ink),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 12,
            backgroundColor: RentoraTokens.accentSoft,
            child: Icon(Icons.person_outline,
                size: 14, color: RentoraTokens.accent),
          ),
          const SizedBox(width: 6),
          const Text('Sarah',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(width: 3),
          const Icon(Icons.keyboard_arrow_down,
              size: 14, color: RentoraTokens.inkMuted),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 180,
      decoration: const BoxDecoration(
        color: RentoraTokens.surface,
        border: Border(right: BorderSide(color: RentoraTokens.border)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sideItem(Icons.dashboard_outlined, 'Dashboard', true),
          _sideItem(Icons.inventory_2_outlined, 'My Listings', false),
          InkWell(
            onTap: () async {
              await Navigator.pushNamed(context, '/owner/add');
              _loadListings();
            },
            borderRadius: BorderRadius.circular(6),
            child: _sideItem(Icons.add_circle_outline, 'Add New Item', false),
          ),
          _sideItem(Icons.assignment_outlined, 'Rental Requests', false),
          _sideItem(Icons.check_circle_outline, 'Active Rentals', false),
          _sideItem(
              Icons.event_available_outlined, 'Manage Availability', false),
          _sideItem(Icons.keyboard_return, 'Returns', false),
          const Spacer(),
          _sideItem(Icons.settings_outlined, 'Settings', false),
          _sideItem(Icons.logout, 'Logout', false),
        ],
      ),
    );
  }

  Widget _sideItem(IconData icon, String label, bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: active ? RentoraTokens.accentSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon,
              size: 14,
              color: active ? RentoraTokens.accent : RentoraTokens.inkMuted),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                color: active ? RentoraTokens.accent : RentoraTokens.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: RentoraTokens.heroTint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showImage = constraints.maxWidth >= 560;
          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, Sarah!',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Manage your accessories and rental activity in one place.',
                      style: TextStyle(
                          fontSize: 12, color: RentoraTokens.inkMuted),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            await Navigator.pushNamed(context, '/owner/add');
                            _loadListings();
                          },
                          icon: const Icon(Icons.add, size: 14),
                          label: const Text('Add New Item',
                              style: TextStyle(fontSize: 12)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: RentoraTokens.accent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/customer'),
                          icon: const Icon(Icons.storefront_outlined, size: 14),
                          label: const Text('Customer Dashboard',
                              style: TextStyle(fontSize: 12)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: RentoraTokens.accent,
                            side: const BorderSide(
                                color: RentoraTokens.accent),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (showImage) ...[
                const SizedBox(width: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=500&q=80',
                    width: 130,
                    height: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 130,
                      height: 90,
                      color: RentoraTokens.accentSoft,
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      ('Total Listings', '${_listings.length}', Icons.inventory_2_outlined),
      ('Pending Requests', '04', Icons.hourglass_empty),
      ('Active Rentals', '06', Icons.check_circle_outline),
      ('Completed Rentals', '18', Icons.verified_outlined),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: stats.map((s) {
          return Container(
            width: 165,
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: RentoraTokens.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: RentoraTokens.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.$1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 10, color: RentoraTokens.inkMuted)),
                      const SizedBox(height: 4),
                      Text(s.$2,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
                Icon(s.$3, size: 16, color: RentoraTokens.inkMuted),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRecentRequests() {
    final rows = [
      ('Amber Gold Embroidered Bridal Gown', 'Maliha Nadeem',
      'Dec 15 - 20, 2026', 'Pending'),
      ('Black Lace Fligarette Abaya', 'Nadia Arif', 'Dec 27 - 30, 2026',
      'Pending'),
      ('Gold Metal Chain', 'Amna Malik', 'Jan 05 - 07, 2026', 'Pending'),
      ('Suede Knee-High Boots', 'Shehla Abbas', 'Jan 09 - 12, 2026', 'Pending'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recent Rental Requests',
            style: GoogleFonts.playfairDisplay(
                fontSize: 18, fontWeight: FontWeight.w500)),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: RentoraTokens.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: RentoraTokens.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 820,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: const BoxDecoration(
                      color: RentoraTokens.surfaceTint,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(10)),
                    ),
                    child: Row(
                      children: const [
                        Expanded(
                            flex: 3,
                            child: Text('Item',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600))),
                        Expanded(
                            flex: 2,
                            child: Text('Renter',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600))),
                        Expanded(
                            flex: 2,
                            child: Text('Rental dates',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600))),
                        Expanded(
                            flex: 1,
                            child: Text('Status',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600))),
                        Expanded(
                            flex: 2,
                            child: Text('Actions',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600))),
                      ],
                    ),
                  ),
                  ...rows.map((r) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: const BoxDecoration(
                        border: Border(
                            top: BorderSide(color: RentoraTokens.border)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: RentoraTokens.accentSoft,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Icon(Icons.checkroom,
                                      size: 12, color: RentoraTokens.accent),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(r.$1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 10)),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                              flex: 2,
                              child: Text(r.$2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 10))),
                          Expanded(
                              flex: 2,
                              child: Text(r.$3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 10,
                                      color: RentoraTokens.inkMuted))),
                          Expanded(
                            flex: 1,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                color: RentoraTokens.warnSoft,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Text(r.$4,
                                  style: const TextStyle(
                                      fontSize: 8,
                                      color: RentoraTokens.warn,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                _miniBtn('Accept', RentoraTokens.accent),
                                const SizedBox(width: 4),
                                _miniBtn('Reject', RentoraTokens.border,
                                    fg: RentoraTokens.ink),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _miniBtn(String label, Color bg, {Color fg = Colors.white}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 9, color: fg, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildMyListings(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent Listings',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 18, fontWeight: FontWeight.w500)),
            const Text('View all →',
                style:
                TextStyle(fontSize: 10, color: RentoraTokens.inkMuted)),
          ],
        ),
        const SizedBox(height: 10),
        if (_loading)
          const SizedBox(
            height: 160,
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_listings.isEmpty)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: RentoraTokens.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: RentoraTokens.border),
            ),
            child: const Text(
              'No listings yet. Click "Add New Item" to publish your first piece.',
              style: TextStyle(fontSize: 11, color: RentoraTokens.inkMuted),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth >= 860
                  ? 3
                  : constraints.maxWidth >= 520
                  ? 2
                  : 1;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _listings.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: crossAxisCount == 3 ? 1.0 : 1.15,
                ),
                itemBuilder: (context, index) {
                  final d = _listings[index];
                  final docId = d['id'].toString();
                  final img = d['cover_image_url']?.toString() ?? '';
                  final status = d['status']?.toString() ?? 'Draft listing';
                  final published = status == 'Published';
                  return Container(
                    decoration: BoxDecoration(
                      color: RentoraTokens.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: RentoraTokens.border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              img.isEmpty
                                  ? Container(
                                color: RentoraTokens.accentSoft,
                                alignment: Alignment.center,
                                child: const Icon(
                                    Icons.image_outlined,
                                    size: 20,
                                    color: RentoraTokens.inkMuted),
                              )
                                  : Image.network(
                                img,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  color: RentoraTokens.accentSoft,
                                  alignment: Alignment.center,
                                  child: const Icon(
                                      Icons.image_outlined,
                                      size: 20,
                                      color: RentoraTokens.inkMuted),
                                ),
                              ),
                              Positioned(
                                top: 6,
                                right: 6,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: published
                                        ? RentoraTokens.successSoft
                                        : RentoraTokens.warnSoft,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    published ? 'Available' : 'Draft',
                                    style: TextStyle(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w600,
                                      color: published
                                          ? RentoraTokens.success
                                          : RentoraTokens.warn,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                d['subcategory']?.toString() ?? 'Accessory',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 9,
                                    color: RentoraTokens.inkMuted),
                              ),
                              Text(
                                d['title']?.toString() ?? 'Untitled',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Rs. ${d['price_per_day'] ?? 0} / day',
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  const Icon(Icons.star,
                                      size: 11, color: RentoraTokens.star),
                                  const Text('4.8',
                                      style: TextStyle(fontSize: 9)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                RentoraAddNewItemScreen(
                                                  editDocId: docId,
                                                  initialData: d,
                                                ),
                                          ),
                                        );
                                        _loadListings();
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        decoration: BoxDecoration(
                                          color: RentoraTokens.surfaceTint,
                                          borderRadius:
                                          BorderRadius.circular(4),
                                          border: Border.all(
                                              color: RentoraTokens.border),
                                        ),
                                        alignment: Alignment.center,
                                        child: const Text('Edit',
                                            style: TextStyle(
                                                fontSize: 9,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () async {
                                        final ok = await showDialog<bool>(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            title:
                                            const Text('Delete listing?'),
                                            content: const Text(
                                                'This will permanently remove the item from Supabase.'),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.pop(
                                                        context, false),
                                                child: const Text('Cancel'),
                                              ),
                                              ElevatedButton(
                                                style:
                                                ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                    RentoraTokens
                                                        .danger),
                                                onPressed: () =>
                                                    Navigator.pop(
                                                        context, true),
                                                child: const Text('Delete'),
                                              ),
                                            ],
                                          ),
                                        );
                                        if (ok == true) {
                                          await Supabase.instance.client
                                              .from('items')
                                              .delete()
                                              .eq('id', docId);
                                          _loadListings();
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                  content:
                                                  Text('Listing deleted.')),
                                            );
                                          }
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        decoration: BoxDecoration(
                                          color: RentoraTokens.dangerSoft,
                                          borderRadius:
                                          BorderRadius.circular(4),
                                        ),
                                        alignment: Alignment.center,
                                        child: const Text('Delete',
                                            style: TextStyle(
                                                fontSize: 9,
                                                fontWeight: FontWeight.w600,
                                                color: RentoraTokens.danger)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
      ],
    );
  }

  Widget _buildActiveRentals() {
    final rows = [
      ('White Corset Dress', 'Iqra Zulfiqar', 'Dec 21 - 25, 2026',
      'Dec 25, 2026', 'In progress'),
      ('Vintage Head Scarf', 'Enji Kharis', 'Dec 8 - 16, 2026', 'Dec 22, 2026',
      'In progress'),
      ('Luxury Sunglasses', 'Ameeba Farooq', 'Dec 19 - 20, 2026',
      'Dec 23, 2026', 'In progress'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Active Rentals',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 18, fontWeight: FontWeight.w500)),
            const Text('View all →',
                style:
                TextStyle(fontSize: 10, color: RentoraTokens.inkMuted)),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: RentoraTokens.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: RentoraTokens.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 820,
              child: Column(
                children: rows.map((r) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 9),
                    decoration: const BoxDecoration(
                      border: Border(
                          top: BorderSide(color: RentoraTokens.border)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: RentoraTokens.accentSoft,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(Icons.checkroom,
                              size: 12, color: RentoraTokens.accent),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            flex: 3,
                            child: Text(r.$1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 10))),
                        Expanded(
                            flex: 2,
                            child: Text(r.$2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 10))),
                        Expanded(
                            flex: 2,
                            child: Text(r.$3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: RentoraTokens.inkMuted))),
                        Expanded(
                            flex: 2,
                            child: Text(r.$4,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: RentoraTokens.inkMuted))),
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: RentoraTokens.successSoft,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(r.$5,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 8,
                                    color: RentoraTokens.success,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingReturns() {
    final rows = [
      ('Orange Embellished Bridal Dress', 'Mahnoor Babar', 'Dec 20, 2026',
      'Due tomorrow'),
      ('Bridal High Heels', 'Ayesha Sohrab', 'Dec 22, 2026', 'Scheduled'),
      ('Silver Wrist Watch', 'Noor Amjad', 'Dec 23, 2026', 'Scheduled'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Upcoming Returns',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 18, fontWeight: FontWeight.w500)),
            const Text('View all →',
                style:
                TextStyle(fontSize: 10, color: RentoraTokens.inkMuted)),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: RentoraTokens.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: RentoraTokens.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 740,
              child: Column(
                children: rows.map((r) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 9),
                    decoration: const BoxDecoration(
                      border: Border(
                          top: BorderSide(color: RentoraTokens.border)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: RentoraTokens.accentSoft,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(Icons.checkroom,
                              size: 12, color: RentoraTokens.accent),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            flex: 3,
                            child: Text(r.$1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 10))),
                        Expanded(
                            flex: 2,
                            child: Text(r.$2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 10))),
                        Expanded(
                            flex: 2,
                            child: Text(r.$3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: RentoraTokens.inkMuted))),
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: r.$4 == 'Due tomorrow'
                                  ? RentoraTokens.warnSoft
                                  : RentoraTokens.surfaceTint,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(r.$4,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                    color: r.$4 == 'Due tomorrow'
                                        ? RentoraTokens.warn
                                        : RentoraTokens.inkMuted)),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// 6. ADD / EDIT NEW ITEM SCREEN (Supabase insert/update + Storage)
// ============================================================
class _PickedPhoto {
  final Uint8List bytes;
  final String name;
  const _PickedPhoto({required this.bytes, required this.name});
}

class RentoraAddNewItemScreen extends StatefulWidget {
  final String? editDocId;
  final Map<String, dynamic>? initialData;

  const RentoraAddNewItemScreen({
    super.key,
    this.editDocId,
    this.initialData,
  });

  @override
  State<RentoraAddNewItemScreen> createState() =>
      _RentoraAddNewItemScreenState();
}

class _RentoraAddNewItemScreenState extends State<RentoraAddNewItemScreen> {
  final _searchController = TextEditingController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _depositController = TextEditingController();
  final _previewPriceController = TextEditingController();
  final _bustController = TextEditingController();
  final _waistController = TextEditingController();
  final _lengthController = TextEditingController();

  String _category = 'Bridal Dresses';
  String _subcategory = 'Lehenga';
  String _condition = 'Like New';
  String _size = 'M';
  int _minRentalDays = 3;
  bool _dryCleaningIncluded = true;
  bool _minorDamageProtection = false;

  DateTime _availableFrom = DateTime(2027, 1, 14);
  DateTime _availableUntil = DateTime(2027, 1, 17);
  DateTime _displayedMonth = DateTime(2027, 1, 1);

  String _city = 'Lahore';
  String _pickupOption = 'Both';
  String _status = 'Draft listing';
  bool _isSaving = false;

  final ImagePicker _picker = ImagePicker();
  final List<_PickedPhoto> _photos = [];
  final List<String> _existingImageUrls = [];

  static const _categories = <String, List<String>>{
    'Bridal Dresses': ['Lehenga', 'Sharara', 'Gown', 'Maxi'],
    'Formal Wear': ['Sherwani', 'Suit', 'Saree'],
    'Accessories': [
      'Jewelry Set',
      'Choker',
      'Earrings',
      'Clutch',
      'Potli',
      'Bridal Bag',
      'Shoes',
      'Heels',
      'Khussa',
      'Flats',
      'Shawls',
    ],
  };

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _titleController.text = d['title']?.toString() ?? '';
      _descriptionController.text = d['description']?.toString() ?? '';
      _priceController.text = (d['price_per_day'] ?? 0).toString();
      _depositController.text = (d['security_deposit'] ?? 0).toString();
      _previewPriceController.text = d['preview_price']?.toString() ?? '0';
      _bustController.text = (d['bust_inches'] ?? 0).toString();
      _waistController.text = (d['waist_inches'] ?? 0).toString();
      _lengthController.text = (d['length_inches'] ?? 0).toString();
      _category = d['category']?.toString() ?? 'Bridal Dresses';
      _subcategory = d['subcategory']?.toString() ?? 'Lehenga';
      _condition = d['condition']?.toString() ?? 'Like New';
      _size = d['size']?.toString() ?? 'M';
      _minRentalDays = int.tryParse('${d['min_rental_days'] ?? 3}') ?? 3;
      _dryCleaningIncluded = d['dry_cleaning_included'] == true;
      _minorDamageProtection = d['minor_damage_protection'] == true;
      _city = d['city']?.toString() ?? 'Lahore';
      _pickupOption = d['pickup_option']?.toString() ?? 'Both';
      _status = d['status']?.toString() ?? 'Draft listing';
      final urls = d['image_urls'];
      if (urls is List) {
        _existingImageUrls.addAll(urls.map((e) => e.toString()));
      } else if (d['cover_image_url'] != null) {
        _existingImageUrls.add(d['cover_image_url'].toString());
      }
    } else {
      // Start with an empty form so demo content is never accidentally published.
      _titleController.clear();
      _descriptionController.clear();
      _priceController.clear();
      _depositController.clear();
      _previewPriceController.clear();
      _bustController.clear();
      _waistController.clear();
      _lengthController.clear();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _depositController.dispose();
    _previewPriceController.dispose();
    _bustController.dispose();
    _waistController.dispose();
    _lengthController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(int slotIndex) async {
    if (_photos.length >= 6 && slotIndex >= _photos.length) return;
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    setState(() {
      final item = _PickedPhoto(bytes: bytes, name: file.name);
      if (slotIndex < _photos.length) {
        _photos[slotIndex] = item;
      } else {
        _photos.add(item);
      }
    });
  }

  Future<void> _saveToSupabase({required bool publish}) async {
    if (_isSaving) return;
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an item title.')),
      );
      return;
    }

    final price = double.tryParse(
      _priceController.text.replaceAll(',', '').trim(),
    );
    if (price == null || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid rental price per day.')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final supabase = Supabase.instance.client;
      final nextStatus = publish ? 'Published' : 'Draft listing';

      // IDs match the category/subcategory records in this Rentora database.
      const categoryIds = <String, int>{
        'Bridal Dresses': 1,
        'Formal Wear': 2,
        'Accessories': 3,
      };
      const subcategoryIds = <String, int>{
        'Lehenga': 1,
        'Sharara': 2,
        'Gown': 3,
        'Maxi': 4,
        'Sherwani': 5,
        'Suit': 6,
        'Saree': 7,
        'Jewelry Set': 8,
        'Clutch': 9,
        'Potli': 10,
        'Shoes': 11,
        'Heels': 12,
        'Shawls': 13,
      };

      // 1. Upload selected photos to the public `item-images` bucket.
      final List<String> imageUrls = [..._existingImageUrls];
      if (_photos.isNotEmpty) {
        imageUrls.clear();
        for (int i = 0; i < _photos.length; i++) {
          final originalName = _photos[i].name;
          final extension = originalName.contains('.')
              ? originalName.split('.').last.toLowerCase()
              : 'jpg';
          final safeExtension = const {'jpg', 'jpeg', 'png', 'webp'}
              .contains(extension)
              ? extension
              : 'jpg';
          final contentType = safeExtension == 'png'
              ? 'image/png'
              : safeExtension == 'webp'
              ? 'image/webp'
              : 'image/jpeg';
          final path =
              'items/${DateTime.now().microsecondsSinceEpoch}_$i.$safeExtension';

          await supabase.storage.from('item-images').uploadBinary(
            path,
            _photos[i].bytes,
            fileOptions: FileOptions(
              contentType: contentType,
              upsert: false,
            ),
          );
          imageUrls.add(
            supabase.storage.from('item-images').getPublicUrl(path),
          );
        }
      }

      // 2. Save all columns supported by public.items.
      final row = <String, dynamic>{
        'owner_id': null, // No-login demo: owner_id is nullable in this schema.
        'category_id': categoryIds[_category],
        'subcategory_id': subcategoryIds[_subcategory],
        'title': _titleController.text.trim(),
        'category': _category,
        'subcategory': _subcategory,
        'description': _descriptionController.text.trim(),
        'condition': _condition,
        'status': nextStatus,
        'size': _size,
        'bust_inches': double.tryParse(_bustController.text.trim()),
        'waist_inches': double.tryParse(_waistController.text.trim()),
        'length_inches': double.tryParse(_lengthController.text.trim()),
        'price_per_day': price,
        'security_deposit': double.tryParse(
          _depositController.text.replaceAll(',', '').trim(),
        ),
        'min_rental_days': _minRentalDays,
        'dry_cleaning_included': _dryCleaningIncluded,
        'minor_damage_protection': _minorDamageProtection,
        'available_from': _availableFrom.toIso8601String().split('T').first,
        'available_until': _availableUntil.toIso8601String().split('T').first,
        'city': _city,
        'pickup_option': _pickupOption,
        'cover_image_url': imageUrls.isNotEmpty ? imageUrls.first : null,
        'owner_name': 'Sarah',
        'owner_role': 'Owner',
        'preview_price': _previewPriceController.text.trim(),
        'updated_at': DateTime.now().toIso8601String(),
      };

      late final String savedItemId;
      final isNewItem = widget.editDocId == null;
      if (isNewItem) {
        final savedItem = await supabase
            .from('items')
            .insert({
          ...row,
          'created_at': DateTime.now().toIso8601String(),
        })
            .select('id')
            .single();
        savedItemId = savedItem['id'].toString();
      } else {
        savedItemId = widget.editDocId!;
        await supabase
            .from('items')
            .update(row)
            .eq('id', savedItemId);
      }

      // 3. Save image metadata for newly-created listings.
      // The cover_image_url on items remains the customer/owner card image.
      String? imageMetadataWarning;
      if (isNewItem && imageUrls.isNotEmpty) {
        try {
          final imageRows = imageUrls.asMap().entries.map((entry) {
            return <String, dynamic>{
              'item_id': savedItemId,
              'image_url': entry.value,
              'is_cover': entry.key == 0,
              'sort_order': entry.key,
            };
          }).toList();
          await supabase.from('item_images').insert(imageRows);
        } catch (imageError) {
          // The item itself is already saved and its cover_image_url is valid.
          debugPrint('ITEM IMAGE RECORD SAVE ERROR: $imageError');
          imageMetadataWarning =
          ' Listing saved, but image details could not be recorded.';
        }
      }

      if (!mounted) return;
      setState(() => _status = nextStatus);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            (publish
                ? 'Listing published to Supabase.'
                : 'Draft saved to Supabase.') +
                (imageMetadataWarning ?? ''),
          ),
        ),
      );

      if (!mounted) return;
      if (!isNewItem) {
        Navigator.maybePop(context);
      } else if (publish) {
        // A fresh dashboard instance reloads the newest listing from Supabase.
        Navigator.pushReplacementNamed(context, '/owner/dashboard');
      }
    } catch (e) {
      debugPrint('SAVE ERROR: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _onCalendarDayTap(DateTime day) {
    setState(() {
      if (day.isBefore(_availableFrom)) {
        _availableFrom = day;
      } else {
        _availableUntil = day;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final photoCountLabel = _photos.isEmpty
        ? '${_existingImageUrls.length} / 6 photos'
        : '${_photos.length} / 6 photos';

    return Scaffold(
      backgroundColor: RentoraTokens.bgCanvas,
      body: Column(
        children: [
          _buildTopHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 36),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildBreadcrumbAndStatus(),
                            const SizedBox(height: 6),
                            _buildTitleAndActions(),
                            const SizedBox(height: 18),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final wide = constraints.maxWidth >= 900;
                                final leftCol = Column(
                                  children: [
                                    _buildBasicInfoCard(),
                                    const SizedBox(height: 14),
                                    _buildSizingCard(),
                                    const SizedBox(height: 14),
                                    _buildPricingCard(),
                                    const SizedBox(height: 14),
                                    _buildAvailabilityCard(),
                                  ],
                                );
                                final rightCol = Column(
                                  children: [
                                    _buildImagesCard(photoCountLabel),
                                    const SizedBox(height: 14),
                                    _buildLivePreviewCard(),
                                  ],
                                );
                                if (!wide) {
                                  return Column(
                                    children: [
                                      leftCol,
                                      const SizedBox(height: 14),
                                      rightCol,
                                    ],
                                  );
                                }
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(flex: 7, child: leftCol),
                                    const SizedBox(width: 18),
                                    Expanded(flex: 4, child: rightCol),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _buildFooter(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: RentoraTokens.bgCanvas,
        border: Border(bottom: BorderSide(color: RentoraTokens.border)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back,
                size: 18, color: RentoraTokens.ink),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: SizedBox(
                height: 34,
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(fontSize: 12),
                  decoration: InputDecoration(
                    hintText: 'Search..',
                    hintStyle: const TextStyle(
                        color: RentoraTokens.inkMuted, fontSize: 12),
                    prefixIcon: const Icon(Icons.search,
                        size: 15, color: RentoraTokens.inkMuted),
                    filled: true,
                    fillColor: RentoraTokens.surface,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide:
                      const BorderSide(color: RentoraTokens.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide:
                      const BorderSide(color: RentoraTokens.border),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none,
                size: 18, color: RentoraTokens.ink),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: RentoraTokens.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: RentoraTokens.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 11,
                  backgroundColor: RentoraTokens.accentSoft,
                  child: Icon(
                    Icons.person_outline,
                    size: 13,
                    color: RentoraTokens.accent,
                  ),
                ),
                SizedBox(width: 6),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Sarah',
                        style: TextStyle(
                            fontSize: 10, fontWeight: FontWeight.w600)),
                    Text('Owner',
                        style: TextStyle(
                            fontSize: 8, color: RentoraTokens.inkMuted)),
                  ],
                ),
                SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down,
                    size: 13, color: RentoraTokens.inkMuted),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreadcrumbAndStatus() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      runSpacing: 6,
      children: [
        Text.rich(
          TextSpan(
            style:
            const TextStyle(fontSize: 11, color: RentoraTokens.inkMuted),
            children: [
              const TextSpan(text: 'Dashboard  >  '),
              TextSpan(
                text: widget.editDocId != null ? 'Edit Item' : 'Add New Item',
                style: const TextStyle(
                  color: RentoraTokens.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: RentoraTokens.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RentoraTokens.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: Color(0xFFB56B45),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Text(_status, style: const TextStyle(fontSize: 10)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTitleAndActions() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      spacing: 10,
      runSpacing: 10,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.editDocId != null ? 'Edit Item' : 'Add New Item',
              style: GoogleFonts.playfairDisplay(
                fontSize: 26,
                fontWeight: FontWeight.w500,
                color: RentoraTokens.ink,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'List your dress or accessory for rent on Rentora',
              style: TextStyle(fontSize: 12, color: RentoraTokens.inkMuted),
            ),
          ],
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton(
              onPressed: _isSaving ? null : () => Navigator.maybePop(context),
              style: TextButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                minimumSize: Size.zero,
              ),
              child: const Text('Cancel',
                  style: TextStyle(fontSize: 12, color: RentoraTokens.ink)),
            ),
            OutlinedButton(
              onPressed:
              _isSaving ? null : () => _saveToSupabase(publish: false),
              style: OutlinedButton.styleFrom(
                backgroundColor: RentoraTokens.surface,
                side: const BorderSide(color: RentoraTokens.border),
                foregroundColor: RentoraTokens.ink,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                minimumSize: Size.zero,
              ),
              child: const Text('Save Draft', style: TextStyle(fontSize: 12)),
            ),
            ElevatedButton(
              onPressed:
              _isSaving ? null : () => _saveToSupabase(publish: true),
              style: ElevatedButton.styleFrom(
                backgroundColor: RentoraTokens.accent,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                minimumSize: Size.zero,
              ),
              child: _isSaving
                  ? const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
                  : const Text('Publish Listing',
                  style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _sectionCard({
    required String step,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RentoraTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: RentoraTokens.surfaceTint,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: RentoraTokens.border),
                ),
                child: Text(
                  step,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: RentoraTokens.accent,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      subtitle,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: RentoraTokens.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    String? hint,
    String? prefixText,
    String? suffixText,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixText: prefixText,
      suffixText: suffixText,
      filled: true,
      fillColor: RentoraTokens.surface,
      isDense: true,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: RentoraTokens.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: RentoraTokens.border),
      ),
    );
  }

  Widget _choiceChip(String label, bool selected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? RentoraTokens.accentSoft : RentoraTokens.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected ? RentoraTokens.accent : RentoraTokens.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check, size: 12, color: RentoraTokens.accent),
              const SizedBox(width: 3),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: RentoraTokens.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicInfoCard() {
    final subcategories = _categories[_category] ?? const ['Lehenga'];
    return _sectionCard(
      step: '01',
      title: 'Basic Information',
      subtitle: "Describe what you're renting and the condition it's in.",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Item Title',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          TextField(
            controller: _titleController,
            style: const TextStyle(fontSize: 12),
            decoration: _inputDecoration(hint: 'e.g., Embroidered Velvet Lehenga'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          const Text('Description',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          TextField(
            controller: _descriptionController,
            maxLines: 3,
            style: const TextStyle(fontSize: 12),
            decoration: _inputDecoration(
                hint: 'Describe fabric, embellishments, and occasion...'),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 480;
              final catField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Category',
                      style:
                      TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    isExpanded: true,
                    style: const TextStyle(fontSize: 12),
                    decoration: _inputDecoration(),
                    items: _categories.keys
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        _category = v;
                        _subcategory = _categories[v]!.first;
                      });
                    },
                  ),
                ],
              );
              final subField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Subcategory',
                      style:
                      TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  DropdownButtonFormField<String>(
                    initialValue: subcategories.contains(_subcategory)
                        ? _subcategory
                        : subcategories.first,
                    isExpanded: true,
                    style: const TextStyle(fontSize: 12),
                    decoration: _inputDecoration(),
                    items: subcategories
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _subcategory = v);
                    },
                  ),
                ],
              );
              if (!isWide) {
                return Column(
                  children: [
                    catField,
                    const SizedBox(height: 12),
                    subField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: catField),
                  const SizedBox(width: 12),
                  Expanded(child: subField),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          const Text('Condition',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: ['New', 'Like New', 'Gently Used', 'Vintage']
                .map(
                  (c) => _choiceChip(
                c,
                _condition == c,
                    () => setState(() => _condition = c),
              ),
            )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSizingCard() {
    return _sectionCard(
      step: '02',
      title: 'Sizing & Measurements',
      subtitle: 'Select the size and provide accurate measurements.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Size Label',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: ['XS', 'S', 'M', 'L', 'XL', 'Free']
                .map(
                  (s) => _choiceChip(
                s,
                _size == s,
                    () => setState(() => _size = s),
              ),
            )
                .toList(),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 420;
              if (!isWide) {
                return Column(
                  children: [
                    _measurementField('Bust', _bustController),
                    const SizedBox(height: 10),
                    _measurementField('Waist', _waistController),
                    const SizedBox(height: 10),
                    _measurementField('Length', _lengthController),
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(
                      child: _measurementField('Bust', _bustController)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: _measurementField('Waist', _waistController)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: _measurementField('Length', _lengthController)),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _measurementField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(fontSize: 12),
          decoration: _inputDecoration(suffixText: 'in'),
        ),
      ],
    );
  }

  Widget _buildPricingCard() {
    return _sectionCard(
      step: '03',
      title: 'Rental Pricing & Terms',
      subtitle: "Set your rates and what's included in each rental",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 480;
              final priceField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Rental Price per Day / Event (Rs.)',
                      style:
                      TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  TextField(
                    controller: _priceController,
                    style: const TextStyle(fontSize: 12),
                    decoration: _inputDecoration(
                      prefixText: 'Rs.  ',
                      suffixText: '/ day',
                    ),
                  ),
                ],
              );
              final depositField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Refundable Security Deposit (Rs.)',
                      style:
                      TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  TextField(
                    controller: _depositController,
                    style: const TextStyle(fontSize: 12),
                    decoration: _inputDecoration(prefixText: 'Rs.  '),
                  ),
                ],
              );
              if (!isWide) {
                return Column(
                  children: [
                    priceField,
                    const SizedBox(height: 12),
                    depositField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: priceField),
                  const SizedBox(width: 12),
                  Expanded(child: depositField),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          const Text('Minimum Rental Duration',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [3, 5, 7]
                .map(
                  (d) => _choiceChip(
                '$d Days',
                _minRentalDays == d,
                    () => setState(() => _minRentalDays = d),
              ),
            )
                .toList(),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: _dryCleaningIncluded,
                    activeColor: RentoraTokens.accent,
                    visualDensity: VisualDensity.compact,
                    onChanged: (v) =>
                        setState(() => _dryCleaningIncluded = v ?? false),
                  ),
                  const Text('Dry Cleaning Included',
                      style: TextStyle(fontSize: 11)),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: _minorDamageProtection,
                    activeColor: RentoraTokens.accent,
                    visualDensity: VisualDensity.compact,
                    onChanged: (v) =>
                        setState(() => _minorDamageProtection = v ?? false),
                  ),
                  const Text('Minor Damage Protection',
                      style: TextStyle(fontSize: 11)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityCard() {
    final fmt = DateFormat('MMM d, yyyy');
    return _sectionCard(
      step: '04',
      title: 'Availability & Location',
      subtitle: 'Choose when and where renters can receive your item.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 480;
              final fromField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Available From',
                      style:
                      TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  InputDecorator(
                    decoration: _inputDecoration(suffixText: ''),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            fmt.format(_availableFrom),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const Icon(Icons.calendar_today_outlined,
                            size: 13, color: RentoraTokens.inkMuted),
                      ],
                    ),
                  ),
                ],
              );
              final untilField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Available Until',
                      style:
                      TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  InputDecorator(
                    decoration: _inputDecoration(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            fmt.format(_availableUntil),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const Icon(Icons.calendar_today_outlined,
                            size: 13, color: RentoraTokens.inkMuted),
                      ],
                    ),
                  ),
                ],
              );
              if (!isWide) {
                return Column(
                  children: [
                    fromField,
                    const SizedBox(height: 12),
                    untilField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: fromField),
                  const SizedBox(width: 12),
                  Expanded(child: untilField),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          _buildCalendarWidget(),
          const SizedBox(height: 12),
          const Text('Location / City',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          DropdownButtonFormField<String>(
            initialValue: _city,
            isExpanded: true,
            style: const TextStyle(fontSize: 12),
            decoration: _inputDecoration(),
            items: const ['Lahore', 'Islamabad', 'Karachi']
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _city = v);
            },
          ),
          const SizedBox(height: 12),
          const Text('Pickup Options',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: ['Self-Pickup', 'Rider Delivery', 'Both']
                .map(
                  (p) => _choiceChip(
                p,
                _pickupOption == p,
                    () => setState(() => _pickupOption = p),
              ),
            )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarWidget() {
    final firstOfMonth =
    DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final startWeekday = firstOfMonth.weekday;
    final gridStart =
    firstOfMonth.subtract(Duration(days: startWeekday - 1));
    final days = List.generate(35, (i) => gridStart.add(Duration(days: i)));

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: RentoraTokens.bgCanvas,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: RentoraTokens.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat('MMMM yyyy').format(_displayedMonth),
                style:
                const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, size: 16),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => setState(() {
                      _displayedMonth = DateTime(
                        _displayedMonth.year,
                        _displayedMonth.month - 1,
                        1,
                      );
                    }),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, size: 16),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => setState(() {
                      _displayedMonth = DateTime(
                        _displayedMonth.year,
                        _displayedMonth.month + 1,
                        1,
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children:
            const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                .map(
                  (d) => Text(
                d,
                style: const TextStyle(
                  fontSize: 10,
                  color: RentoraTokens.inkMuted,
                ),
              ),
            )
                .toList(),
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: days.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 3,
              crossAxisSpacing: 3,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (context, index) {
              final day = days[index];
              final inMonth = day.month == _displayedMonth.month;
              final isEndpoint = _isSameDay(day, _availableFrom) ||
                  _isSameDay(day, _availableUntil);
              final inRange = !day.isBefore(_availableFrom) &&
                  !day.isAfter(_availableUntil);

              Color bg = Colors.transparent;
              Color fg = inMonth
                  ? RentoraTokens.ink
                  : RentoraTokens.inkMuted.withOpacity(0.45);
              if (inRange) bg = RentoraTokens.accentSoft;
              if (isEndpoint) {
                bg = RentoraTokens.accent;
                fg = Colors.white;
              }

              return InkWell(
                onTap: () => _onCalendarDayTap(day),
                borderRadius: BorderRadius.circular(5),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '${day.day}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight:
                        isEndpoint ? FontWeight.w600 : FontWeight.w400,
                        color: fg,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Widget _buildImagesCard(String countLabel) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RentoraTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Item Images',
                  style: GoogleFonts.playfairDisplay(fontSize: 16)),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: RentoraTokens.surfaceTint,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: RentoraTokens.border),
                ),
                child: Text(countLabel, style: const TextStyle(fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 3),
          const Text(
            'Lead with a clear, full-length photo.',
            style: TextStyle(fontSize: 11, color: RentoraTokens.inkMuted),
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: () => _pickPhoto(_photos.length),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              decoration: BoxDecoration(
                color: RentoraTokens.bgCanvas,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: RentoraTokens.border),
              ),
              child: Column(
                children: const [
                  Icon(Icons.file_upload_outlined,
                      size: 18, color: RentoraTokens.inkMuted),
                  SizedBox(height: 6),
                  Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      style: TextStyle(
                        fontSize: 11,
                        color: RentoraTokens.inkMuted,
                      ),
                      children: [
                        TextSpan(text: 'Drag and drop or '),
                        TextSpan(
                          text: 'browse files',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: RentoraTokens.ink,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Up to 6 photos · 3:4 portrait recommended',
                    textAlign: TextAlign.center,
                    style:
                    TextStyle(fontSize: 10, color: RentoraTokens.inkMuted),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, idx) {
              final hasPicked = idx < _photos.length;
              final hasExisting =
                  !hasPicked && idx < _existingImageUrls.length;
              return InkWell(
                onTap: () => _pickPhoto(idx),
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  decoration: BoxDecoration(
                    color: RentoraTokens.bgCanvas,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: RentoraTokens.border),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (hasPicked)
                        Image.memory(_photos[idx].bytes, fit: BoxFit.cover)
                      else if (hasExisting)
                        Image.network(_existingImageUrls[idx], fit: BoxFit.cover)
                      else if (idx < 3)
                          Container(
                            color: const Color(0xFF4A181A),
                            alignment: Alignment.center,
                            child: const Icon(Icons.checkroom,
                                size: 16, color: Color(0xFFD9B675)),
                          )
                        else
                          const Center(
                            child: Icon(Icons.add,
                                size: 16, color: RentoraTokens.inkMuted),
                          ),
                      if (idx == 0)
                        Positioned(
                          top: 4,
                          left: 4,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 1.5),
                            decoration: BoxDecoration(
                              color: RentoraTokens.ink,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: const Text(
                              'Cover',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 8),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLivePreviewCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: RentoraTokens.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RentoraTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Live Preview',
                  style: GoogleFonts.playfairDisplay(fontSize: 16)),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: RentoraTokens.surfaceTint,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: RentoraTokens.border),
                ),
                child:
                const Text('Renter view', style: TextStyle(fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 3),
          const Text(
            'How your item will appear to renters.',
            style: TextStyle(fontSize: 11, color: RentoraTokens.inkMuted),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: RentoraTokens.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: RentoraTokens.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 72,
                  height: 92,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A181A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _photos.isNotEmpty
                      ? Image.memory(_photos.first.bytes, fit: BoxFit.cover)
                      : _existingImageUrls.isNotEmpty
                      ? Image.network(_existingImageUrls.first,
                      fit: BoxFit.cover)
                      : const Icon(Icons.checkroom,
                      color: Color(0xFFD9B675), size: 28),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _titleController.text.isEmpty
                            ? 'Embroidered Velvet Lehenga'
                            : _titleController.text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text('By Sarah',
                          style: TextStyle(
                              fontSize: 10, color: RentoraTokens.inkMuted)),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Rs. ${_previewPriceController.text} ',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: '/ $_minRentalDays days',
                              style: const TextStyle(
                                fontSize: 10,
                                color: RentoraTokens.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: List.generate(
                          5,
                              (_) => const Icon(Icons.star,
                              size: 11, color: RentoraTokens.star),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: RentoraTokens.accent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            minimumSize: Size.zero,
                            textStyle: const TextStyle(fontSize: 11),
                          ),
                          child: const Text('Rent Now'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
