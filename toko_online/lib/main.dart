import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const TokoApp());
}

// ===============================================================
// 1. IDENTITAS TOKO (ganti di sini kalau mau)
// ===============================================================
const String namaToko = 'SERASI';
const String sloganToko = 'Gaya yang serasi untukmu';

const Color warnaUtama = Color(0xFF1F4D3F); // hijau tua
const Color warnaAksen = Color(0xFFF2A93B); // kuning emas (bintang)
const Color warnaDiskon = Color(0xFFE5484D); // merah diskon
const Color warnaLatar = Color(0xFFFAF7F2); // krem lembut
const Color warnaTeks = Color(0xFF1C1C1C);
const Color warnaTeksRedup = Color(0xFF6B6B6B);
const Color warnaHijauMuda = Color(0xFFDCEBE4);

// Gaya huruf untuk judul (memakai font bawaan Flutter).
TextStyle judulSerif({
  double ukuran = 20,
  Color warna = warnaTeks,
  FontWeight berat = FontWeight.w700,
  double jarak = 0,
}) {
  return TextStyle(
    fontSize: ukuran,
    color: warna,
    fontWeight: berat,
    letterSpacing: jarak,
  );
}

// Bayangan lembut untuk kartu.
BoxDecoration hiasanKartu({double radius = 16}) {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(radius),
    boxShadow: const [
      BoxShadow(
        color: Color(0x14000000),
        blurRadius: 14,
        offset: Offset(0, 5),
      ),
    ],
  );
}

// Supaya geser dengan mouse juga jalan saat dites di Chrome.
class PerilakuScroll extends MaterialScrollBehavior {
  const PerilakuScroll();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
      };
}

ThemeData buatTema() {
  final skema = ColorScheme.fromSeed(seedColor: warnaUtama).copyWith(
    primary: warnaUtama,
    onPrimary: Colors.white,
    surface: Colors.white,
    onSurface: warnaTeks,
  );
  final dasar = ThemeData(
    useMaterial3: true,
    colorScheme: skema,
    scaffoldBackgroundColor: warnaLatar,
  );

  return dasar.copyWith(
    textTheme: dasar.textTheme.apply(
      bodyColor: warnaTeks,
      displayColor: warnaTeks,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: warnaLatar,
      foregroundColor: warnaTeks,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: warnaHijauMuda,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    ),
  );
}

class TokoApp extends StatelessWidget {
  const TokoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: namaToko,
      debugShowCheckedModeBanner: false,
      scrollBehavior: const PerilakuScroll(),
      theme: buatTema(),
      home: const HalamanUtama(),
    );
  }
}

// ===============================================================
// 2. DATA PRODUK
// ===============================================================
class Produk {
  final String nama;
  final String merek;
  final String ikon;
  final String kategori;
  final String deskripsi;
  final int harga; // harga normal
  final int diskon; // persen, 0 = tidak diskon
  final double rating; // data contoh
  final int terjual; // data contoh
  final Color warna;
  final List<String> ukuran; // kosong = tidak ada pilihan ukuran

  const Produk({
    required this.nama,
    required this.merek,
    required this.ikon,
    required this.kategori,
    required this.deskripsi,
    required this.harga,
    required this.warna,
    this.diskon = 0,
    this.rating = 4.8,
    this.terjual = 100,
    this.ukuran = const [],
  });

  int get hargaAkhir => harga * (100 - diskon) ~/ 100;
  bool get adaDiskon => diskon > 0;
  // Contoh: 'Kaos Polos Premium' -> assets/images/kaos_polos_premium.jpg
  String get gambar =>
      'assets/images/${nama.toLowerCase().replaceAll(' ', '_')}.jpg';
}

const List<String> daftarKategori = [
  'Semua',
  'Pakaian',
  'Tas & Sepatu',
  'Aksesoris',
  'Elektronik',
];

const Map<String, IconData> ikonKategori = {
  'Semua': Icons.apps_rounded,
  'Pakaian': Icons.checkroom_outlined,
  'Tas & Sepatu': Icons.backpack_outlined,
  'Aksesoris': Icons.watch_outlined,
  'Elektronik': Icons.headphones_outlined,
};

const Map<String, Color> warnaKategori = {
  'Semua': Color(0xFFE8F1F8),
  'Pakaian': Color(0xFFFBE9E7),
  'Tas & Sepatu': Color(0xFFFFF3E0),
  'Aksesoris': Color(0xFFE0F2F1),
  'Elektronik': Color(0xFFECEFF1),
};

const List<String> _ukuranBaju = ['S', 'M', 'L', 'XL'];
const List<String> _ukuranSepatu = ['39', '40', '41', '42', '43'];

const List<Produk> daftarProduk = [
  Produk(
    nama: 'Kaos Polos Premium',
    merek: 'URBAN BASIC',
    ikon: '👕',
    kategori: 'Pakaian',
    deskripsi: 'Kaos katun combed 30s yang adem, lembut, dan tidak mudah melar.',
    harga: 85000,
    rating: 4.8,
    terjual: 2400,
    warna: Color(0xFFE8F1F8),
    ukuran: _ukuranBaju,
  ),
  Produk(
    nama: 'Kemeja Flanel Kotak',
    merek: 'NORTHLINE',
    ikon: '👔',
    kategori: 'Pakaian',
    deskripsi: 'Kemeja flanel motif kotak dengan bahan tebal dan hangat.',
    harga: 210000,
    diskon: 20,
    rating: 4.7,
    terjual: 860,
    warna: Color(0xFFFBE9E7),
    ukuran: _ukuranBaju,
  ),
  Produk(
    nama: 'Jaket Hoodie Fleece',
    merek: 'NORTHLINE',
    ikon: '🧥',
    kategori: 'Pakaian',
    deskripsi: 'Hoodie berbahan fleece lembut, cocok untuk cuaca dingin.',
    harga: 299000,
    diskon: 30,
    rating: 4.9,
    terjual: 1300,
    warna: Color(0xFFEDE7F6),
    ukuran: _ukuranBaju,
  ),
  Produk(
    nama: 'Sepatu Sneakers Putih',
    merek: 'STRIDE',
    ikon: '👟',
    kategori: 'Tas & Sepatu',
    deskripsi: 'Sepatu ringan dengan sol empuk, cocok untuk jalan santai.',
    harga: 459000,
    diskon: 25,
    rating: 4.8,
    terjual: 1900,
    warna: Color(0xFFFFF3E0),
    ukuran: _ukuranSepatu,
  ),
  Produk(
    nama: 'Tas Ransel Urban',
    merek: 'DAYPACK CO',
    ikon: '🎒',
    kategori: 'Tas & Sepatu',
    deskripsi: 'Ransel muat laptop 14 inci dengan banyak kantong.',
    harga: 249000,
    rating: 4.6,
    terjual: 740,
    warna: Color(0xFFE8F5E9),
  ),
  Produk(
    nama: 'Topi Baseball Classic',
    merek: 'CAPITAL',
    ikon: '🧢',
    kategori: 'Aksesoris',
    deskripsi: 'Topi dengan ukuran yang bisa diatur di bagian belakang.',
    harga: 69000,
    rating: 4.5,
    terjual: 520,
    warna: Color(0xFFFFEBEE),
  ),
  Produk(
    nama: 'Jam Tangan Analog',
    merek: 'TIMELESS',
    ikon: '⌚',
    kategori: 'Aksesoris',
    deskripsi: 'Jam tangan analog dengan tali kulit dan kaca anti gores.',
    harga: 529000,
    diskon: 15,
    rating: 4.9,
    terjual: 380,
    warna: Color(0xFFF5F0E6),
  ),
  Produk(
    nama: 'Kacamata Hitam Retro',
    merek: 'SUNNY',
    ikon: '🕶️',
    kategori: 'Aksesoris',
    deskripsi: 'Kacamata hitam dengan lensa anti silau dan perlindungan UV.',
    harga: 219000,
    diskon: 40,
    rating: 4.7,
    terjual: 970,
    warna: Color(0xFFE0F2F1),
  ),
  Produk(
    nama: 'Headphone Wireless',
    merek: 'SOUNDLY',
    ikon: '🎧',
    kategori: 'Elektronik',
    deskripsi: 'Headphone nyaman untuk mendengarkan musik berjam-jam.',
    harga: 329000,
    rating: 4.8,
    terjual: 1100,
    warna: Color(0xFFECEFF1),
  ),
  Produk(
    nama: 'Powerbank 10000 mAh',
    merek: 'VOLT',
    ikon: '🔋',
    kategori: 'Elektronik',
    deskripsi: 'Powerbank ringkas dengan dua port USB dan pengisian cepat.',
    harga: 195000,
    diskon: 10,
    rating: 4.6,
    terjual: 3200,
    warna: Color(0xFFFFF8E1),
  ),
  Produk(
    nama: 'Speaker Bluetooth Mini',
    merek: 'SOUNDLY',
    ikon: '🔊',
    kategori: 'Elektronik',
    deskripsi: 'Speaker portabel dengan suara jernih dan baterai awet.',
    harga: 369000,
    diskon: 35,
    rating: 4.7,
    terjual: 1500,
    warna: Color(0xFFE3F2FD),
  ),
  Produk(
    nama: 'Botol Minum 750 ml',
    merek: 'HYDRA',
    ikon: '🥤',
    kategori: 'Aksesoris',
    deskripsi: 'Botol minum tahan bocor, mudah dibawa ke mana saja.',
    harga: 55000,
    rating: 4.5,
    terjual: 4100,
    warna: Color(0xFFE8EAF6),
  ),
];

// ===============================================================
// 3. FUNGSI BANTU
// ===============================================================
String formatRupiah(int angka) {
  final teks = angka.toString();
  final hasil = StringBuffer();
  for (int i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) {
      hasil.write('.');
    }
    hasil.write(teks[i]);
  }
  return 'Rp $hasil';
}

String formatWaktu(DateTime w) {
  final jam = w.hour.toString().padLeft(2, '0');
  final menit = w.minute.toString().padLeft(2, '0');
  return '${w.day}/${w.month}/${w.year} $jam:$menit';
}

// 1200 menjadi "1,2rb", 850 tetap "850".
String formatTerjual(int n) {
  if (n < 1000) return '$n';
  var rb = (n / 1000).toStringAsFixed(1).replaceAll('.', ',');
  if (rb.endsWith(',0')) {
    rb = rb.substring(0, rb.length - 2);
  }
  return '${rb}rb';
}

const int ongkosKirim = 15000;
const int batasGratisOngkir = 300000;

int hitungOngkir(int subtotal) {
  return subtotal >= batasGratisOngkir ? 0 : ongkosKirim;
}

String teksOngkir(int ongkir) {
  return ongkir == 0 ? 'GRATIS' : formatRupiah(ongkir);
}

// ===============================================================
// 4. STATE: KERANJANG, WISHLIST, RIWAYAT
// ===============================================================
class ItemKeranjang {
  final Produk produk;
  final String ukuran;
  int jumlah;

  ItemKeranjang({
    required this.produk,
    required this.ukuran,
    this.jumlah = 1,
  });
}

class Keranjang extends ChangeNotifier {
  final List<ItemKeranjang> _item = [];

  List<ItemKeranjang> get item => List.unmodifiable(_item);

  int get totalItem => _item.fold<int>(0, (jumlah, i) => jumlah + i.jumlah);

  int get totalHarga => _item.fold<int>(
        0,
        (total, i) => total + i.produk.hargaAkhir * i.jumlah,
      );

  void tambah(Produk produk, String ukuran) {
    final index = _item.indexWhere(
      (i) => i.produk.nama == produk.nama && i.ukuran == ukuran,
    );
    if (index == -1) {
      _item.add(ItemKeranjang(produk: produk, ukuran: ukuran));
    } else {
      _item[index].jumlah++;
    }
    notifyListeners();
  }

  void kurang(ItemKeranjang item) {
    final index = _item.indexOf(item);
    if (index == -1) return;
    if (_item[index].jumlah > 1) {
      _item[index].jumlah--;
    } else {
      _item.removeAt(index);
    }
    notifyListeners();
  }

  void kosongkan() {
    _item.clear();
    notifyListeners();
  }
}

class Wishlist extends ChangeNotifier {
  final Set<String> _nama = {};

  bool ada(Produk produk) => _nama.contains(produk.nama);

  void toggle(Produk produk) {
    if (!_nama.remove(produk.nama)) {
      _nama.add(produk.nama);
    }
    notifyListeners();
  }

  List<Produk> get produk {
    return daftarProduk.where((p) => _nama.contains(p.nama)).toList();
  }
}

class Pesanan {
  final String id;
  final DateTime waktu;
  final String nama;
  final String alamat;
  final String metode;
  final List<ItemKeranjang> item;
  final int subtotal;
  final int ongkir;

  const Pesanan({
    required this.id,
    required this.waktu,
    required this.nama,
    required this.alamat,
    required this.metode,
    required this.item,
    required this.subtotal,
    required this.ongkir,
  });

  int get total => subtotal + ongkir;
}

class RiwayatPesanan extends ChangeNotifier {
  final List<Pesanan> _daftar = [];

  List<Pesanan> get daftar => List.unmodifiable(_daftar);

  void tambah(Pesanan pesanan) {
    _daftar.insert(0, pesanan);
    notifyListeners();
  }
}

final Keranjang keranjang = Keranjang();
final Wishlist wishlist = Wishlist();
final RiwayatPesanan riwayat = RiwayatPesanan();

// ===============================================================
// 5. KOMPONEN KECIL YANG DIPAKAI BERULANG
// ===============================================================
class GambarProduk extends StatelessWidget {
  final Produk produk;
  final double ukuranIkon;

  const GambarProduk({
    super.key,
    required this.produk,
    required this.ukuranIkon,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      produk.gambar,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      // Dipakai kalau fotonya belum ada.
      errorBuilder: (context, error, stackTrace) => Container(
        color: produk.warna,
        alignment: Alignment.center,
        child: Icon(
          ikonKategori[produk.kategori],
          size: ukuranIkon,
          color: warnaTeksRedup,
        ),
      ),
    );
  }
}

class LabelDiskon extends StatelessWidget {
  final int diskon;

  const LabelDiskon({super.key, required this.diskon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: warnaDiskon,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '-$diskon%',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class TeksHarga extends StatelessWidget {
  final Produk produk;
  final double ukuran;

  const TeksHarga({super.key, required this.produk, required this.ukuran});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            formatRupiah(produk.hargaAkhir),
            style: TextStyle(
              fontSize: ukuran,
              fontWeight: FontWeight.w800,
              color: produk.adaDiskon ? warnaDiskon : warnaUtama,
            ),
          ),
          if (produk.adaDiskon) ...[
            const SizedBox(width: 6),
            Text(
              formatRupiah(produk.harga),
              style: TextStyle(
                fontSize: ukuran - 3,
                color: Colors.grey.shade500,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class BarisRating extends StatelessWidget {
  final Produk produk;
  final double ukuran;

  const BarisRating({super.key, required this.produk, this.ukuran = 12});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: ukuran + 3, color: warnaAksen),
          const SizedBox(width: 2),
          Text(
            '${produk.rating}',
            style: TextStyle(fontSize: ukuran, fontWeight: FontWeight.w700),
          ),
          Text(
            '  •  ${formatTerjual(produk.terjual)} terjual',
            style: TextStyle(fontSize: ukuran - 1, color: warnaTeksRedup),
          ),
        ],
      ),
    );
  }
}

class TombolWishlist extends StatelessWidget {
  final Produk produk;
  final bool bulat;

  const TombolWishlist({super.key, required this.produk, this.bulat = false});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: wishlist,
      builder: (context, _) {
        final suka = wishlist.ada(produk);
        final ikon = Icon(
          suka ? Icons.favorite : Icons.favorite_border,
          size: 20,
          color: suka ? warnaDiskon : warnaTeks,
        );

        if (!bulat) {
          return IconButton(
            tooltip: 'Wishlist',
            icon: ikon,
            onPressed: () => wishlist.toggle(produk),
          );
        }

        return Material(
          color: Colors.white,
          elevation: 2,
          shadowColor: Colors.black26,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => wishlist.toggle(produk),
            child: Padding(
              padding: const EdgeInsets.all(7),
              child: ikon,
            ),
          ),
        );
      },
    );
  }
}

class TombolKeranjang extends StatelessWidget {
  const TombolKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: keranjang,
      builder: (context, _) {
        return IconButton(
          tooltip: 'Keranjang',
          icon: Badge(
            backgroundColor: warnaDiskon,
            isLabelVisible: keranjang.totalItem > 0,
            label: Text('${keranjang.totalItem}'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HalamanKeranjang()),
            );
          },
        );
      },
    );
  }
}

// Pilihan berbentuk kotak (untuk ukuran dan metode pembayaran).
class ChipPilihan extends StatelessWidget {
  final String label;
  final bool dipilih;
  final VoidCallback onTap;

  const ChipPilihan({
    super.key,
    required this.label,
    required this.dipilih,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        constraints: const BoxConstraints(minWidth: 52),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        decoration: BoxDecoration(
          color: dipilih ? warnaUtama : Colors.white,
          border: Border.all(
            color: dipilih ? warnaUtama : Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            style: TextStyle(
              color: dipilih ? Colors.white : warnaTeks,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

// Judul bagian dengan huruf serif.
Widget judulBagian(String teks, {Widget? aksi}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(teks, style: judulSerif(ukuran: 20)),
        if (aksi != null) aksi,
      ],
    ),
  );
}

const SliverGridDelegate delegateGridProduk =
    SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 230,
  mainAxisSpacing: 14,
  crossAxisSpacing: 14,
  childAspectRatio: 0.6,
);

// ===============================================================
// 6. KARTU PRODUK
// ===============================================================
class KartuProduk extends StatelessWidget {
  final Produk produk;

  const KartuProduk({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: hiasanKartu(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.white,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HalamanDetail(produk: produk),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      GambarProduk(produk: produk, ukuranIkon: 64),
                      if (produk.adaDiskon)
                        Positioned(
                          top: 10,
                          left: 10,
                          child: LabelDiskon(diskon: produk.diskon),
                        ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: TombolWishlist(produk: produk, bulat: true),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        produk.merek,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: warnaTeksRedup,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        produk.nama,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      BarisRating(produk: produk),
                      const SizedBox(height: 4),
                      TeksHarga(produk: produk, ukuran: 14),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===============================================================
// 7. HALAMAN UTAMA (kerangka + menu bawah)
// ===============================================================
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _tab = 0;

  static const List<String> _judul = ['', 'Kategori', 'Wishlist', 'Pesanan'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _tab == 0
            ? Text(
                namaToko,
                style: judulSerif(
                  ukuran: 26,
                  berat: FontWeight.w800,
                  jarak: 5,
                  warna: warnaUtama,
                ),
              )
            : Text(_judul[_tab], style: judulSerif(ukuran: 22)),
        actions: const [TombolKeranjang()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: IndexedStack(
            index: _tab,
            children: const [
              TabBeranda(),
              TabKategori(),
              TabWishlist(),
              TabPesanan(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) {
          setState(() {
            _tab = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: warnaUtama),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded, color: warnaUtama),
            label: 'Kategori',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite, color: warnaUtama),
            label: 'Wishlist',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long, color: warnaUtama),
            label: 'Pesanan',
          ),
        ],
      ),
    );
  }
}

// ===============================================================
// 8. TAB BERANDA
// ===============================================================
class TabBeranda extends StatefulWidget {
  const TabBeranda({super.key});

  @override
  State<TabBeranda> createState() => _TabBerandaState();
}

class _TabBerandaState extends State<TabBeranda> {
  String _kategori = 'Semua';
  String _kataCari = '';

  List<Produk> get _hasil {
    final kata = _kataCari.toLowerCase();
    return daftarProduk.where((p) {
      final cocokKategori = _kategori == 'Semua' || p.kategori == _kategori;
      final cocokCari = p.nama.toLowerCase().contains(kata) ||
          p.merek.toLowerCase().contains(kata);
      return cocokKategori && cocokCari;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasil;
    final sedangCari = _kataCari.isNotEmpty;
    final tampilkanPromo = !sedangCari && _kategori == 'Semua';

    return CustomScrollView(
      slivers: [
        // Sapaan dan pencarian
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat datang',
                  style: TextStyle(fontSize: 13, color: warnaTeksRedup),
                ),
                const SizedBox(height: 2),
                Text('Temukan produk pilihan',
                    style: judulSerif(ukuran: 22)),
                const SizedBox(height: 14),
                Container(
                  decoration: hiasanKartu(radius: 14),
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Cari produk atau merek',
                      prefixIcon: Icon(Icons.search_rounded),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    onChanged: (teks) {
                      setState(() {
                        _kataCari = teks;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!sedangCari) const SliverToBoxAdapter(child: BannerCarousel()),
        if (!sedangCari) const SliverToBoxAdapter(child: StripKeunggulan()),
        SliverToBoxAdapter(
          child: KategoriBulat(
            terpilih: _kategori,
            onPilih: (kategori) {
              setState(() {
                _kategori = kategori;
              });
            },
          ),
        ),
        if (tampilkanPromo) const SliverToBoxAdapter(child: FlashSale()),
        SliverToBoxAdapter(
          child: judulBagian(
            _kategori == 'Semua' ? 'Pilihan untuk kamu' : _kategori,
            aksi: Text(
              '${hasil.length} produk',
              style: const TextStyle(color: warnaTeksRedup),
            ),
          ),
        ),
        if (hasil.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: Text('Produk tidak ditemukan')),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
            sliver: SliverGrid(
              gridDelegate: delegateGridProduk,
              delegate: SliverChildBuilderDelegate(
                (context, index) => KartuProduk(produk: hasil[index]),
                childCount: hasil.length,
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------
// Banner promo yang bergeser otomatis
// ---------------------------------------------------------------
class DataBanner {
  final String label;
  final String judul;
  final String subjudul;
  final IconData ikon;
  final List<Color> warna;

  const DataBanner({
    required this.label,
    required this.judul,
    required this.subjudul,
    required this.ikon,
    required this.warna,
  });
}

const List<DataBanner> daftarBanner = [
  DataBanner(
    label: 'PROMO AKHIR TAHUN',
    judul: 'Diskon hingga 40%',
    subjudul: 'Fashion dan gadget pilihan dengan harga spesial',
    ikon: Icons.local_offer_outlined,
    warna: [Color(0xFF1F4D3F), Color(0xFF3E8E6F)],
  ),
  DataBanner(
    label: 'KOLEKSI BARU',
    judul: 'Gaya terbaru harianmu',
    subjudul: 'Temukan padanan yang serasi untuk semua suasana',
    ikon: Icons.shopping_bag_outlined,
    warna: [Color(0xFF8A5A14), Color(0xFFE0A030)],
  ),
  DataBanner(
    label: 'GRATIS ONGKIR',
    judul: 'Belanja lebih hemat',
    subjudul: 'Min. belanja Rp 300.000 ke seluruh Indonesia',
    ikon: Icons.local_shipping_outlined,
    warna: [Color(0xFFB4410E), Color(0xFFF2742B)],
  ),
];

class BannerCarousel extends StatefulWidget {
  const BannerCarousel({super.key});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  final PageController _kontrol = PageController();
  Timer? _timer;
  int _halaman = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_kontrol.hasClients) return;
      final berikutnya = (_halaman + 1) % daftarBanner.length;
      _kontrol.animateToPage(
        berikutnya,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: SizedBox(
        height: 180,
        child: Stack(
          children: [
            PageView.builder(
              controller: _kontrol,
              itemCount: daftarBanner.length,
              onPageChanged: (index) {
                setState(() {
                  _halaman = index;
                });
              },
              itemBuilder: (context, index) {
                final b = daftarBanner[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: b.warna,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      // Lingkaran dekorasi
                      Positioned(
                        right: -40,
                        top: -40,
                        child: Container(
                          width: 170,
                          height: 170,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withAlpha(28),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 70,
                        bottom: -60,
                        child: Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withAlpha(20),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 16, 28),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withAlpha(40),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      b.label,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    b.judul,
                                    style: judulSerif(
                                      ukuran: 24,
                                      warna: Colors.white,
                                      berat: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    b.subjudul,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(b.ikon, size: 64, color: Colors.white70),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(daftarBanner.length, (index) {
                  final aktif = index == _halaman;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: aktif ? 20 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: aktif ? Colors.white : Colors.white54,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// Strip keunggulan toko
// ---------------------------------------------------------------
class StripKeunggulan extends StatelessWidget {
  const StripKeunggulan({super.key});

  Widget _butir(IconData ikon, String judul, String sub) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: warnaHijauMuda,
            ),
            child: Icon(ikon, size: 20, color: warnaUtama),
          ),
          const SizedBox(height: 6),
          Text(
            judul,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
          Text(
            sub,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10.5, color: warnaTeksRedup),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 4),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: hiasanKartu(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _butir(Icons.local_shipping_outlined, 'Gratis Ongkir', 'Min. Rp 300rb'),
          _butir(Icons.verified_outlined, '100% Original', 'Produk terjamin'),
          _butir(Icons.autorenew_rounded, 'Retur 30 Hari', 'Mudah dan cepat'),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// Kategori berbentuk lingkaran berwarna
// ---------------------------------------------------------------
class KategoriBulat extends StatelessWidget {
  final String terpilih;
  final ValueChanged<String> onPilih;

  const KategoriBulat({
    super.key,
    required this.terpilih,
    required this.onPilih,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 112,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        itemCount: daftarKategori.length,
        separatorBuilder: (context, index) => const SizedBox(width: 18),
        itemBuilder: (context, index) {
          final kategori = daftarKategori[index];
          final aktif = kategori == terpilih;
          return GestureDetector(
            onTap: () => onPilih(kategori),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 58,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: warnaKategori[kategori] ?? Colors.grey.shade100,
                    border: Border.all(
                      color: aktif ? warnaUtama : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                  child: Icon(
                    ikonKategori[kategori],
                    size: 26,
                    color: warnaUtama,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  kategori,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: aktif ? FontWeight.w800 : FontWeight.w500,
                    color: aktif ? warnaUtama : warnaTeks,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------
// Flash sale dengan hitung mundur
// ---------------------------------------------------------------
class FlashSale extends StatefulWidget {
  const FlashSale({super.key});

  @override
  State<FlashSale> createState() => _FlashSaleState();
}

class _FlashSaleState extends State<FlashSale> {
  Timer? _timer;
  Duration _sisa = Duration.zero;

  void _hitung() {
    final sekarang = DateTime.now();
    final akhir = DateTime(
      sekarang.year,
      sekarang.month,
      sekarang.day,
      23,
      59,
      59,
    );
    _sisa = akhir.difference(sekarang);
  }

  @override
  void initState() {
    super.initState();
    _hitung();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(_hitung);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _kotakWaktu(int nilai) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: warnaDiskon,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        nilai.toString().padLeft(2, '0'),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daftar = daftarProduk.where((p) => p.diskon >= 25).toList();
    final jam = _sisa.inHours;
    final menit = _sisa.inMinutes % 60;
    final detik = _sisa.inSeconds % 60;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0EC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                const Icon(Icons.bolt_rounded, color: warnaDiskon),
                const SizedBox(width: 2),
                Text('Flash Sale', style: judulSerif(ukuran: 19)),
                const Spacer(),
                _kotakWaktu(jam),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3),
                  child: Text(':', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                _kotakWaktu(menit),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3),
                  child: Text(':', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                _kotakWaktu(detik),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 292,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: daftar.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 160,
                  child: KartuProduk(produk: daftar[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================================================
// 9. TAB KATEGORI
// ===============================================================
class TabKategori extends StatelessWidget {
  const TabKategori({super.key});

  @override
  Widget build(BuildContext context) {
    final daftar = daftarKategori.where((k) => k != 'Semua').toList();

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: daftar.length,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final kategori = daftar[index];
        final jumlah =
            daftarProduk.where((p) => p.kategori == kategori).length;

        return InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HalamanKategori(kategori: kategori),
              ),
            );
          },
          child: Container(
            height: 108,
            padding: const EdgeInsets.symmetric(horizontal: 22),
            decoration: BoxDecoration(
              color: warnaKategori[kategori],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(kategori, style: judulSerif(ukuran: 21)),
                      const SizedBox(height: 4),
                      Text(
                        '$jumlah produk',
                        style: const TextStyle(color: warnaTeksRedup),
                      ),
                    ],
                  ),
                ),
                Icon(ikonKategori[kategori], size: 48, color: warnaUtama),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
        );
      },
    );
  }
}

class HalamanKategori extends StatelessWidget {
  final String kategori;

  const HalamanKategori({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {
    final daftar = daftarProduk.where((p) => p.kategori == kategori).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(kategori, style: judulSerif(ukuran: 22)),
        actions: const [TombolKeranjang()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: delegateGridProduk,
            itemCount: daftar.length,
            itemBuilder: (context, index) => KartuProduk(produk: daftar[index]),
          ),
        ),
      ),
    );
  }
}

// ===============================================================
// 10. KONDISI KOSONG (dipakai wishlist, pesanan, keranjang)
// ===============================================================
class TampilanKosong extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String? keterangan;
  final Widget? tombol;

  const TampilanKosong({
    super.key,
    required this.ikon,
    required this.judul,
    this.keterangan,
    this.tombol,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: warnaHijauMuda,
              ),
              child: Icon(ikon, size: 52, color: warnaUtama),
            ),
            const SizedBox(height: 18),
            Text(judul, style: judulSerif(ukuran: 20)),
            if (keterangan != null) ...[
              const SizedBox(height: 6),
              Text(
                keterangan!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: warnaTeksRedup),
              ),
            ],
            if (tombol != null) ...[
              const SizedBox(height: 18),
              tombol!,
            ],
          ],
        ),
      ),
    );
  }
}

// ===============================================================
// 11. TAB WISHLIST
// ===============================================================
class TabWishlist extends StatelessWidget {
  const TabWishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: wishlist,
      builder: (context, _) {
        final daftar = wishlist.produk;

        if (daftar.isEmpty) {
          return const TampilanKosong(
            ikon: Icons.favorite_border_rounded,
            judul: 'Wishlist masih kosong',
            keterangan: 'Ketuk ikon hati pada produk untuk menyimpannya di sini',
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: delegateGridProduk,
          itemCount: daftar.length,
          itemBuilder: (context, index) => KartuProduk(produk: daftar[index]),
        );
      },
    );
  }
}

// ===============================================================
// 12. TAB PESANAN
// ===============================================================
class TabPesanan extends StatelessWidget {
  const TabPesanan({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: riwayat,
      builder: (context, _) {
        if (riwayat.daftar.isEmpty) {
          return const TampilanKosong(
            ikon: Icons.receipt_long_outlined,
            judul: 'Belum ada pesanan',
            keterangan: 'Pesanan yang kamu buat akan muncul di sini',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: riwayat.daftar.length,
          itemBuilder: (context, index) {
            final p = riwayat.daftar[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              decoration: hiasanKartu(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: ExpansionTile(
                  shape: const Border(),
                  collapsedShape: const Border(),
                  leading: const CircleAvatar(
                    backgroundColor: warnaHijauMuda,
                    child: Icon(Icons.inventory_2_outlined, color: warnaUtama),
                  ),
                  title: Text(
                    p.id,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${formatWaktu(p.waktu)} • ${formatRupiah(p.total)}',
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...p.item.map((i) {
                      final ukuran =
                          i.ukuran == '-' ? '' : ' (${i.ukuran})';
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          '${i.produk.nama}$ukuran x${i.jumlah}'
                          ' - ${formatRupiah(i.produk.hargaAkhir * i.jumlah)}',
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Text('Penerima: ${p.nama}'),
                    Text('Alamat: ${p.alamat}'),
                    Text('Pembayaran: ${p.metode}'),
                    Text('Ongkos kirim: ${teksOngkir(p.ongkir)}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ===============================================================
// 13. HALAMAN DETAIL PRODUK
// ===============================================================
class HalamanDetail extends StatefulWidget {
  final Produk produk;

  const HalamanDetail({super.key, required this.produk});

  @override
  State<HalamanDetail> createState() => _HalamanDetailState();
}

class _HalamanDetailState extends State<HalamanDetail> {
  String? _ukuran;

  void _tambahKeKeranjang() {
    final p = widget.produk;

    if (p.ukuran.isNotEmpty && _ukuran == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih ukuran terlebih dahulu'),
          duration: Duration(seconds: 1),
        ),
      );
      return;
    }

    keranjang.tambah(p, _ukuran ?? '-');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${p.nama} masuk keranjang'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.produk;

    return Scaffold(
      appBar: AppBar(
        actions: [
          TombolWishlist(produk: p),
          const TombolKeranjang(),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar besar dengan sudut membulat
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: SizedBox(
                      width: double.infinity,
                      height: 360,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          GambarProduk(produk: p, ukuranIkon: 130),
                          if (p.adaDiskon)
                            Positioned(
                              top: 14,
                              left: 14,
                              child: LabelDiskon(diskon: p.diskon),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.merek,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          color: warnaTeksRedup,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(p.nama, style: judulSerif(ukuran: 26)),
                      const SizedBox(height: 8),
                      BarisRating(produk: p, ukuran: 14),
                      const SizedBox(height: 12),
                      TeksHarga(produk: p, ukuran: 24),
                      if (p.adaDiskon) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Hemat ${formatRupiah(p.harga - p.hargaAkhir)}',
                          style: const TextStyle(
                            color: warnaDiskon,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      if (p.ukuran.isNotEmpty) ...[
                        Text('Pilih ukuran', style: judulSerif(ukuran: 17)),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: p.ukuran.map((u) {
                            return ChipPilihan(
                              label: u,
                              dipilih: _ukuran == u,
                              onTap: () {
                                setState(() {
                                  _ukuran = u;
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                      ],
                      Text('Detail produk', style: judulSerif(ukuran: 17)),
                      const SizedBox(height: 8),
                      Text(
                        p.deskripsi,
                        style: const TextStyle(height: 1.5),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: hiasanKartu(),
                        child: const Column(
                          children: [
                            _BarisInfo(
                              ikon: Icons.local_shipping_outlined,
                              teks:
                                  'Gratis ongkir untuk belanja min. Rp 300.000',
                            ),
                            _BarisInfo(
                              ikon: Icons.autorenew_rounded,
                              teks: 'Pengembalian mudah dalam 30 hari',
                            ),
                            _BarisInfo(
                              ikon: Icons.verified_outlined,
                              teks: '100% produk original',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 16,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              height: 54,
              child: FilledButton.icon(
                onPressed: _tambahKeKeranjang,
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Tambah ke Keranjang'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BarisInfo extends StatelessWidget {
  final IconData ikon;
  final String teks;

  const _BarisInfo({required this.ikon, required this.teks});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(ikon, size: 20, color: warnaUtama),
          const SizedBox(width: 12),
          Expanded(child: Text(teks)),
        ],
      ),
    );
  }
}

// ===============================================================
// 14. HALAMAN KERANJANG
// ===============================================================
class KontrolJumlah extends StatelessWidget {
  final ItemKeranjang item;

  const KontrolJumlah({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => keranjang.kurang(item),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.remove, size: 18),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              '${item.jumlah}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => keranjang.tambah(item.produk, item.ukuran),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.add, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Keranjang', style: judulSerif(ukuran: 22)),
      ),
      body: ListenableBuilder(
        listenable: keranjang,
        builder: (context, _) {
          if (keranjang.item.isEmpty) {
            return TampilanKosong(
              ikon: Icons.shopping_bag_outlined,
              judul: 'Keranjang kamu kosong',
              keterangan: 'Yuk, cari produk yang serasi untukmu',
              tombol: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Mulai Belanja'),
                ),
              ),
            );
          }

          final subtotal = keranjang.totalHarga;
          final ongkir = hitungOngkir(subtotal);
          final kurang = batasGratisOngkir - subtotal;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: keranjang.item.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = keranjang.item[index];
                        final p = item.produk;
                        return Container(
                          padding: const EdgeInsets.all(10),
                          decoration: hiasanKartu(),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 84,
                                height: 104,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: GambarProduk(
                                    produk: p,
                                    ukuranIkon: 36,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.merek,
                                      style: const TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.5,
                                        color: warnaTeksRedup,
                                      ),
                                    ),
                                    Text(
                                      p.nama,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    if (item.ukuran != '-')
                                      Text(
                                        'Ukuran: ${item.ukuran}',
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: warnaTeksRedup,
                                        ),
                                      ),
                                    const SizedBox(height: 6),
                                    TeksHarga(produk: p, ukuran: 14),
                                    const SizedBox(height: 10),
                                    KontrolJumlah(item: item),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  // Ringkasan di bagian bawah
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x1A000000),
                          blurRadius: 20,
                          offset: Offset(0, -4),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      top: false,
                      child: Column(
                        children: [
                          if (kurang > 0) ...[
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Tambah ${formatRupiah(kurang)} lagi untuk gratis ongkir',
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: subtotal / batasGratisOngkir,
                                minHeight: 6,
                                color: warnaUtama,
                                backgroundColor: Colors.grey.shade200,
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                          _BarisTotal(
                            label: 'Subtotal',
                            nilai: formatRupiah(subtotal),
                          ),
                          _BarisTotal(
                            label: 'Ongkos kirim',
                            nilai: teksOngkir(ongkir),
                          ),
                          const SizedBox(height: 4),
                          _BarisTotal(
                            label: 'Total',
                            nilai: formatRupiah(subtotal + ongkir),
                            tebal: true,
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: FilledButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const HalamanCheckout(),
                                  ),
                                );
                              },
                              child: const Text('Checkout'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BarisTotal extends StatelessWidget {
  final String label;
  final String nilai;
  final bool tebal;

  const _BarisTotal({
    required this.label,
    required this.nilai,
    this.tebal = false,
  });

  @override
  Widget build(BuildContext context) {
    final gaya = TextStyle(
      fontSize: tebal ? 18 : 15,
      fontWeight: tebal ? FontWeight.w800 : FontWeight.normal,
      color: tebal ? warnaUtama : warnaTeks,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: gaya),
          Text(nilai, style: gaya),
        ],
      ),
    );
  }
}

// ===============================================================
// 15. HALAMAN CHECKOUT
// ===============================================================
class HalamanCheckout extends StatefulWidget {
  const HalamanCheckout({super.key});

  @override
  State<HalamanCheckout> createState() => _HalamanCheckoutState();
}

class _HalamanCheckoutState extends State<HalamanCheckout> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _teleponCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  static const List<String> _daftarMetode = [
    'Transfer Bank',
    'E-Wallet',
    'COD (Bayar di Tempat)',
  ];
  String _metode = 'Transfer Bank';

  @override
  void dispose() {
    _namaCtrl.dispose();
    _teleponCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  void _buatPesanan() {
    if (!_formKey.currentState!.validate()) return;

    final salinan = keranjang.item
        .map(
          (i) => ItemKeranjang(
            produk: i.produk,
            ukuran: i.ukuran,
            jumlah: i.jumlah,
          ),
        )
        .toList();

    final subtotal = keranjang.totalHarga;
    final sekarang = DateTime.now();
    final pesanan = Pesanan(
      id: 'INV-${sekarang.millisecondsSinceEpoch % 100000}',
      waktu: sekarang,
      nama: _namaCtrl.text.trim(),
      alamat: _alamatCtrl.text.trim(),
      metode: _metode,
      item: salinan,
      subtotal: subtotal,
      ongkir: hitungOngkir(subtotal),
    );

    riwayat.tambah(pesanan);
    keranjang.kosongkan();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanSukses(pesanan: pesanan),
      ),
    );
  }

  InputDecoration _hiasan(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: warnaUtama, width: 1.6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = keranjang.totalHarga;
    final ongkir = hitungOngkir(subtotal);

    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout', style: judulSerif(ukuran: 22)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Alamat pengiriman', style: judulSerif(ukuran: 18)),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _namaCtrl,
                    decoration: _hiasan('Nama penerima'),
                    validator: (nilai) {
                      if (nilai == null || nilai.trim().isEmpty) {
                        return 'Nama wajib diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _teleponCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: _hiasan('Nomor telepon'),
                    validator: (nilai) {
                      final nomor = nilai?.trim() ?? '';
                      if (!RegExp(r'^\+?[0-9]{9,15}$').hasMatch(nomor)) {
                        return 'Isi 9-15 digit angka';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _alamatCtrl,
                    maxLines: 3,
                    decoration: _hiasan('Alamat lengkap'),
                    validator: (nilai) {
                      if (nilai == null || nilai.trim().isEmpty) {
                        return 'Alamat wajib diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 26),
                  Text('Metode pembayaran', style: judulSerif(ukuran: 18)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _daftarMetode.map((metode) {
                      return ChipPilihan(
                        label: metode,
                        dipilih: _metode == metode,
                        onTap: () {
                          setState(() {
                            _metode = metode;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 26),
                  Text('Ringkasan pesanan', style: judulSerif(ukuran: 18)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: hiasanKartu(),
                    child: Column(
                      children: [
                        ...keranjang.item.map((i) {
                          final ukuran =
                              i.ukuran == '-' ? '' : ' (${i.ukuran})';
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${i.produk.nama}$ukuran x${i.jumlah}',
                                  ),
                                ),
                                Text(
                                  formatRupiah(
                                    i.produk.hargaAkhir * i.jumlah,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const Divider(height: 24),
                        _BarisTotal(
                          label: 'Subtotal',
                          nilai: formatRupiah(subtotal),
                        ),
                        _BarisTotal(
                          label: 'Ongkos kirim',
                          nilai: teksOngkir(ongkir),
                        ),
                        const SizedBox(height: 4),
                        _BarisTotal(
                          label: 'Total bayar',
                          nilai: formatRupiah(subtotal + ongkir),
                          tebal: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      onPressed: _buatPesanan,
                      child: const Text('Buat Pesanan'),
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

// ===============================================================
// 16. HALAMAN PESANAN BERHASIL
// ===============================================================
class HalamanSukses extends StatelessWidget {
  final Pesanan pesanan;

  const HalamanSukses({super.key, required this.pesanan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 132,
                  height: 132,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: warnaHijauMuda,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 80,
                    color: warnaUtama,
                  ),
                ),
                const SizedBox(height: 22),
                Text('Pesanan berhasil!', style: judulSerif(ukuran: 26)),
                const SizedBox(height: 10),
                const Text(
                  'Terima kasih sudah berbelanja di',
                  style: TextStyle(color: warnaTeksRedup),
                ),
                Text(
                  namaToko,
                  style: judulSerif(
                    ukuran: 18,
                    warna: warnaUtama,
                    jarak: 3,
                    berat: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: hiasanKartu(),
                  child: Column(
                    children: [
                      Text('Nomor pesanan: ${pesanan.id}'),
                      const SizedBox(height: 2),
                      Text('Metode: ${pesanan.metode}'),
                      const SizedBox(height: 8),
                      Text(
                        formatRupiah(pesanan.total),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: warnaUtama,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: 260,
                  height: 54,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text('Lanjut Belanja'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}