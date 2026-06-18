// ======================================================
// BARBERSHOP MANAGEMENT SYSTEM
// Project Struktur Data dan PBO
//
// File ini berisi:
// - Semua class, enum, dan struktur data
// - Implementasi OOP dan Struktur Data
// ======================================================

import 'dart:collection';

// ======================================================
// ENUM
// ======================================================

enum StatusPesanan { pending, approved, revisi, selesai }

enum PaymentMethod { cash, qris }

enum PackageType { single, combo }

// ======================================================
// LIST DATA UNTUK FORM
// ======================================================

List<String> jenisRambutList = [
  "Lurus", "Ikal", "Keriting", "Bergelombang", "Tipis", "Tebal"
];

List<String> bentukWajahList = [
  "Oval", "Bulat", "Kotak", "Diamond", "Heart", "Oblong"
];

List<String> kondisiRambutList = [
  "Normal", "Rusak", "Bercabang", "Berminyak", "Kering", "Rontok"
];

List<String> modelAtasList = [
  "Buzz Cut", "Crew Cut", "French Crop", "Pompadour", "Comma Hair",
  "Two Block", "Mullet", "Quiff", "Middle Part", "Slick Back",
  "Mohawk", "Textured Crop", "Caesar Cut", "Curtain Hair",
  "Ivy League", "Side Part", "Wolf Cut", "Edgar Cut"
];

List<String> modelSampingList = [
  "Low Taper", "Mid Taper", "High Taper", "Low Fade", "Mid Fade",
  "High Fade", "Burst Fade", "Drop Fade", "Undercut"
];

List<String> jenisGarisList = [
  "Garis Lurus", "Double Line", "Lightning", "Custom"
];

List<String> kumisJenggotList = [
  "Tidak", "Kumis Saja", "Jenggot Saja", "Rapikan Keduanya"
];

List<String> warnaNatural = [
  "Black", "Dark Brown", "Brown", "Chocolate", "Mocha", "Caramel"
];

List<String> warnaKorean = [
  "Ash Grey", "Ash Brown", "Ash Blonde", "Rose Brown",
  "Milk Tea", "Smokey Grey"
];

List<String> warnaAnime = [
  "Silver", "White", "Blue", "Sky Blue", "Purple", "Pink",
  "Red", "Green", "Orange"
];

List<String> warnaFashion = [
  "Burgundy", "Wine Red", "Copper", "Golden Blonde",
  "Platinum Blonde", "Rose Gold"
];

List<String> semuaWarna = [
  ...warnaNatural, ...warnaKorean, ...warnaAnime, ...warnaFashion,
];

List<String> teknikPewarnaan = [
  "Full Color", "Highlight", "Ombre", "Balayage", "Gradasi", "Hidden Color"
];

List<String> daftarProduk = [
  "Pomade", "Hair Tonic", "Vitamin Rambut", "Powder", "Shampoo",
  "Conditioner", "Sabun Cuci Muka", "Minyak Kemiri", "Hair Serum",
];

List<String> daftarFinishing = [
  "Pomade", "Hair Tonic", "Vitamin Rambut", "Powder", "Makarizo",
];

// ======================================================
// MAP HARGA
// Struktur Data: Map
// Key = nama layanan/produk, Value = harga
// ======================================================

class Harga {
  static const Map<String, int> layanan = {
    "Potong Rambut": 35000,
    "Cat Warna": 120000,
  };

  static const Map<String, int> produk = {
    "Pomade": 50000,
    "Hair Tonic": 40000,
    "Shampoo": 35000,
    "Conditioner": 35000,
    "Vitamin Rambut": 45000,
    "Powder": 25000,
    "Sabun Cuci Muka": 30000,
    "Minyak Kemiri": 40000,
    "Hair Serum": 50000,
    "Makarizo": 35000,
  };
}

// ======================================================
// CLASS OrderDetail
//
// Menyimpan semua detail pesanan dalam satu objek.
// Digunakan oleh SingleOrder dan ComboOrder.
// ======================================================

class OrderDetail {
  String hairType;
  String faceShape;
  String hairCondition;
  String topModel;
  String sideModel;
  String garis;
  String garisType;
  String garisDescription;
  String kumisJenggot;
  String keramas;
  List<String> colors;
  String coloringMethod;
  List<String> products;
  List<String> finishing;

  OrderDetail({
    this.hairType = '-',
    this.faceShape = '-',
    this.hairCondition = '-',
    this.topModel = '-',
    this.sideModel = '-',
    this.garis = '-',
    this.garisType = '-',
    this.garisDescription = '-',
    this.kumisJenggot = '-',
    this.keramas = '-',
    this.colors = const [],
    this.coloringMethod = '-',
    this.products = const [],
    this.finishing = const [],
  });
}

// ======================================================
// ABSTRACT CLASS Order
//
// Konsep PBO:
// - Abstract class
// - Class induk untuk SingleOrder dan ComboOrder
// - Method abstrak: hitungTotal(), tampilkanDetail()
// ======================================================

abstract class Order {
  int id;
  String date;
  String packageName;
  StatusPesanan status;
  OrderDetail detail;

  Order({
    required this.id,
    required this.date,
    required this.packageName,
    this.status = StatusPesanan.pending,
    required this.detail,
  });

  // Method abstrak - akan dioverride oleh child class
  double hitungTotal();
  void tampilkanDetail();
}

// ======================================================
// CLASS SingleOrder extends Order
//
// Konsep PBO:
// - Inheritance (extends Order)
// - Polymorphism (override hitungTotal, tampilkanDetail)
//
// Untuk paket Single (1 layanan).
// ======================================================

class SingleOrder extends Order {
  SingleOrder({
    required super.id,
    required super.date,
    required super.packageName,
    required super.detail,
  });

  @override
  double hitungTotal() {
    double total = 0;
    if (packageName.contains("Potong")) {
      total += Harga.layanan["Potong Rambut"]!;
    } else if (packageName.contains("Warna")) {
      total += Harga.layanan["Cat Warna"]!;
    }
    for (var p in detail.products) {
      total += Harga.produk[p] ?? 0;
    }
    for (var f in detail.finishing) {
      if (!detail.products.contains(f)) {
        total += Harga.produk[f] ?? 0;
      }
    }
    return total;
  }

  @override
  void tampilkanDetail() {
    print("");
    print("============================================");
    print("  PESANAN #$id - $packageName");
    print("============================================");
    print("  Tanggal : $date");
    print("  Status  : ${_statusLabel()}");
    _cetakFields();
    print("============================================");
  }

  String _statusLabel() {
    switch (status) {
      case StatusPesanan.pending: return "PENDING";
      case StatusPesanan.approved: return "APPROVED";
      case StatusPesanan.revisi: return "REVISI";
      case StatusPesanan.selesai: return "SELESAI";
    }
  }

  void _cetakFields() {
    bool potong = packageName.contains("Potong");
    bool warna = packageName.contains("Warna");
    bool produk = packageName.contains("Produk");

    if (potong) {
      print("");
      print("  --- POTONG RAMBUT ---");
      print("  Model Atas      : ${detail.topModel}");
      print("  Model Samping   : ${detail.sideModel}");
      if (detail.garis == "Ya") {
        print("  Garis           : ${detail.garisType}");
        if (detail.garisType == "Custom") {
          print("  Deskripsi       : ${detail.garisDescription}");
        }
      } else {
        print("  Garis           : ${detail.garis}");
      }
      print("  Kumis & Jenggot : ${detail.kumisJenggot}");
      print("  Keramas         : ${detail.keramas}");
    }

    if (warna) {
      print("");
      print("  --- CAT WARNA ---");
      print("  Warna  : ${detail.colors.join(', ')}");
      print("  Teknik : ${detail.coloringMethod}");
    }

    if (produk) {
      print("");
      print("  --- PRODUK ---");
      if (detail.products.isEmpty) {
        print("  -");
      } else {
        for (var p in detail.products) {
          print("  - $p");
        }
      }
    }

    if (detail.finishing.isNotEmpty) {
      print("");
      print("  --- FINISHING ---");
      for (var f in detail.finishing) {
        print("  - $f");
      }
    }
  }
}

// ======================================================
// CLASS ComboOrder extends Order
//
// Konsep PBO:
// - Inheritance (extends Order)
// - Polymorphism (override hitungTotal, tampilkanDetail)
//
// Untuk paket Combo (2-3 layanan).
// hitungTotal memberikan diskon combo 10%.
// ======================================================

class ComboOrder extends Order {
  ComboOrder({
    required super.id,
    required super.date,
    required super.packageName,
    required super.detail,
  });

  @override
  double hitungTotal() {
    double total = 0;
    if (packageName.contains("Potong")) {
      total += Harga.layanan["Potong Rambut"]!;
    }
    if (packageName.contains("Warna") || packageName.contains("Cat")) {
      total += Harga.layanan["Cat Warna"]!;
    }
    for (var p in detail.products) {
      total += Harga.produk[p] ?? 0;
    }
    for (var f in detail.finishing) {
      if (!detail.products.contains(f)) {
        total += Harga.produk[f] ?? 0;
      }
    }
    // Diskon combo 10%
    return total * 0.9;
  }

  @override
  void tampilkanDetail() {
    print("");
    print("============================================");
    print("  PESANAN #$id - $packageName");
    print("============================================");
    print("  Tanggal : $date");
    print("  Status  : ${_statusLabel()}");
    _cetakFields();
    print("============================================");
  }

  String _statusLabel() {
    switch (status) {
      case StatusPesanan.pending: return "PENDING";
      case StatusPesanan.approved: return "APPROVED";
      case StatusPesanan.revisi: return "REVISI";
      case StatusPesanan.selesai: return "SELESAI";
    }
  }

  void _cetakFields() {
    bool potong = packageName.contains("Potong");
    bool warna = packageName.contains("Warna") || packageName.contains("Cat");
    bool produk = packageName.contains("Produk") || packageName.contains("Lengkap");

    if (potong) {
      print("");
      print("  --- POTONG RAMBUT ---");
      print("  Jenis Rambut    : ${detail.hairType}");
      print("  Bentuk Wajah    : ${detail.faceShape}");
      print("  Kondisi Rambut  : ${detail.hairCondition}");
      print("  Model Atas      : ${detail.topModel}");
      print("  Model Samping   : ${detail.sideModel}");
      if (detail.garis == "Ya") {
        print("  Garis           : ${detail.garisType}");
        if (detail.garisType == "Custom") {
          print("  Deskripsi       : ${detail.garisDescription}");
        }
      } else {
        print("  Garis           : ${detail.garis}");
      }
      print("  Kumis & Jenggot : ${detail.kumisJenggot}");
      print("  Keramas         : ${detail.keramas}");
    }

    if (warna) {
      print("");
      print("  --- CAT WARNA ---");
      print("  Warna  : ${detail.colors.join(', ')}");
      print("  Teknik : ${detail.coloringMethod}");
    }

    if (produk) {
      print("");
      print("  --- PRODUK ---");
      if (detail.products.isEmpty) {
        print("  -");
      } else {
        for (var p in detail.products) {
          print("  - $p");
        }
      }
    }

    if (detail.finishing.isNotEmpty) {
      print("");
      print("  --- FINISHING ---");
      for (var f in detail.finishing) {
        print("  - $f");
      }
    }
  }
}

// ======================================================
// CLASS Customer
//
// Konsep PBO:
// - Class
// - Constructor
// - Encapsulation (variabel private _name)
// ======================================================

class Customer {
  String _name;

  Customer(this._name);

  String get name => _name;

  bool login(String inputName) {
    return _name == inputName;
  }
}

// ======================================================
// CLASS Review
// ======================================================

class Review {
  String customerName;
  int rating;
  String komentar;

  Review({
    required this.customerName,
    required this.rating,
    required this.komentar,
  });

  void tampilkan() {
    print("  Rating   : ${'*' * rating} ($rating/5)");
    print("  Komentar : $komentar");
  }
}

// ======================================================
// QUEUE MANAGER
//
// Struktur Data: Queue
// Konsep FIFO: First In First Out
//
// Pelanggan yang pertama masuk
// akan diproses terlebih dahulu.
// ======================================================

class QueueManager {
  Queue<QueueEntry> _queue = Queue<QueueEntry>();
  int _counter = 1;

  // Tambah antrian dan return nomor antrian
  String enqueue(String customerName, Order order) {
    String number = "A${_counter.toString().padLeft(3, '0')}";
    _queue.addLast(QueueEntry(
      customerName: customerName,
      order: order,
      queueNumber: number,
    ));
    _counter++;
    return number;
  }

  // Ambil antrian paling depan (FIFO)
  QueueEntry? dequeue() {
    if (_queue.isEmpty) return null;
    return _queue.removeFirst();
  }

  // Lihat antrian paling depan
  QueueEntry? peek() {
    if (_queue.isEmpty) return null;
    return _queue.first;
  }

  bool get isEmpty => _queue.isEmpty;
  int get length => _queue.length;
}

class QueueEntry {
  final String customerName;
  final Order order;
  final String queueNumber;

  QueueEntry({
    required this.customerName,
    required this.order,
    required this.queueNumber,
  });
}

// ======================================================
// HISTORY SEARCHER
//
// Struktur Data: Searching
// Algoritma: Linear Search
//
// Mencari riwayat dengan menelusuri satu per satu
// seluruh elemen dalam List.
//
// Pencarian dilakukan terhadap:
// - Nama paket
// - Model rambut atas
// - Model rambut samping
// - Garis dan jenis garis
// - Deskripsi garis
// - Kumis dan jenggot
// - Warna rambut
// - Metode pewarnaan
// - Produk
// - Finishing
//
// Tidak mencari:
// - ID
// - Tanggal
// ======================================================

class HistorySearcher {
  // Implementasi Linear Search
  List<Order> cari(List<Order> histories, String keyword) {
    List<Order> hasil = [];
    String lowerKeyword = keyword.toLowerCase();

    // Linear Search: telusuri satu per satu
    for (var h in histories) {
      if (_cocok(h, lowerKeyword)) {
        hasil.add(h);
      }
    }

    return hasil;
  }

  bool _cocok(Order h, String keyword) {
    // Periksa nama paket
    if (h.packageName.toLowerCase().contains(keyword)) return true;

    // Periksa model atas
    if (h.detail.topModel.toLowerCase().contains(keyword)) return true;

    // Periksa model samping
    if (h.detail.sideModel.toLowerCase().contains(keyword)) return true;

    // Periksa garis
    String garisStatus = h.detail.garis == "Ya" ? "Ada" : "Tidak Ada";
    if (garisStatus.toLowerCase().contains(keyword)) return true;
    if (h.detail.garis.toLowerCase().contains(keyword)) return true;

    // Periksa jenis garis
    if (h.detail.garisType.toLowerCase().contains(keyword)) return true;

    // Periksa deskripsi garis
    if (h.detail.garisDescription.toLowerCase().contains(keyword)) return true;

    // Periksa kumis/jenggot
    if (h.detail.kumisJenggot.toLowerCase().contains(keyword)) return true;

    // Periksa setiap warna
    for (var warna in h.detail.colors) {
      if (warna.toLowerCase().contains(keyword)) return true;
    }

    // Periksa metode pewarnaan
    if (h.detail.coloringMethod.toLowerCase().contains(keyword)) return true;

    // Periksa setiap produk
    for (var produk in h.detail.products) {
      if (produk.toLowerCase().contains(keyword)) return true;
    }

    // Periksa setiap finishing
    for (var fin in h.detail.finishing) {
      if (fin.toLowerCase().contains(keyword)) return true;
    }

    return false;
  }
}

// ======================================================
// HISTORY SORTER
//
// Struktur Data: Sorting
// Algoritma: Bubble Sort
//
// Mengurutkan riwayat berdasarkan tanggal.
// Tidak menggunakan fungsi sort bawaan.
// ======================================================

class HistorySorter {
  // Bubble Sort: Terbaru ke Terlama
  List<Order> urutkanTerbaru(List<Order> histories) {
    List<Order> result = List.from(histories);

    for (int i = 0; i < result.length - 1; i++) {
      for (int j = 0; j < result.length - i - 1; j++) {
        if (_parseTanggal(result[j].date).isBefore(
            _parseTanggal(result[j + 1].date))) {
          Order temp = result[j];
          result[j] = result[j + 1];
          result[j + 1] = temp;
        }
      }
    }

    return result;
  }

  // Bubble Sort: Terlama ke Terbaru
  List<Order> urutkanTerlama(List<Order> histories) {
    List<Order> result = List.from(histories);

    for (int i = 0; i < result.length - 1; i++) {
      for (int j = 0; j < result.length - i - 1; j++) {
        if (_parseTanggal(result[j].date).isAfter(
            _parseTanggal(result[j + 1].date))) {
          Order temp = result[j];
          result[j] = result[j + 1];
          result[j + 1] = temp;
        }
      }
    }

    return result;
  }

  DateTime _parseTanggal(String dateStr) {
    List<String> parts = dateStr.split('-');
    return DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
  }
}

// ======================================================
// REVISION STACK (BONUS)
//
// Struktur Data: Stack
//
// Menyimpan state OrderDetail sebelum perubahan.
// User dapat undo kembali ke state sebelumnya.
// ======================================================

class RevisionStack {
  List<OrderDetail> _stack = [];

  void pushState(OrderDetail detail) {
    _stack.add(detail);
  }

  OrderDetail? undo() {
    if (_stack.isEmpty) return null;
    return _stack.removeLast();
  }

  bool get canUndo => _stack.isNotEmpty;
  void clear() => _stack.clear();
}

// ======================================================
// RINCIAN BIAYA
// ======================================================

void tampilkanRincian(Order order) {
  print("");
  print("  --- RINCIAN BIAYA ---");

  double total = 0;
  bool potong = order.packageName.contains("Potong");
  bool warna = order.packageName.contains("Warna") ||
               order.packageName.contains("Cat");
  bool combo = order is ComboOrder;

  if (potong) {
    int h = Harga.layanan["Potong Rambut"]!;
    print("  Potong Rambut          Rp $h");
    total += h;
  }

  if (warna) {
    int h = Harga.layanan["Cat Warna"]!;
    print("  Cat Warna              Rp $h");
    total += h;
  }

  for (var p in order.detail.products) {
    int h = Harga.produk[p] ?? 0;
    print("  ${p}${' ' * (22 - p.length)} Rp $h");
    total += h;
  }

  for (var f in order.detail.finishing) {
    if (!order.detail.products.contains(f)) {
      int h = Harga.produk[f] ?? 0;
      print("  ${f}${' ' * (22 - f.length)} Rp $h");
      total += h;
    }
  }

  if (combo) {
    double diskon = total * 0.1;
    print("  ------------------------------");
    print("  Subtotal               Rp ${total.toInt()}");
    print("  Diskon Combo 10%       Rp ${diskon.toInt()}");
    print("  TOTAL                  Rp ${(total - diskon).toInt()}");
  } else {
    print("  ------------------------------");
    print("  TOTAL                  Rp ${total.toInt()}");
  }
}

// ======================================================
// 15 DATA RIWAYAT AWAL
//
// Variasi:
// - 3 Single Potong (1, 8)
// - 2 Single Cat (2, 9)
// - 2 Single Produk (3, 10)
// - 2 Combo Potong + Cat (4, 11)
// - 2 Combo Potong + Produk (5, 13)
// - 1 Combo Cat + Produk (6)
// - 3 Combo Lengkap (7, 12, 14, 15)
// ======================================================

List<Order> dummyHistories = [
  // ---- 1. Single Potong Rambut ----
  SingleOrder(
    id: 1,
    date: "10-01-2026",
    packageName: "Single Potong Rambut",
    detail: OrderDetail(
      topModel: "Pompadour",
      sideModel: "Low Fade",
      garis: "Tidak",
      kumisJenggot: "Tidak",
      keramas: "Ya",
      finishing: ["Pomade"],
    ),
  ),

  // ---- 2. Single Cat Warna ----
  SingleOrder(
    id: 2,
    date: "15-01-2026",
    packageName: "Single Cat Warna",
    detail: OrderDetail(
      colors: ["Silver"],
      coloringMethod: "Full Color",
      finishing: ["Powder"],
    ),
  ),

  // ---- 3. Single Produk ----
  SingleOrder(
    id: 3,
    date: "20-01-2026",
    packageName: "Single Produk",
    detail: OrderDetail(
      products: ["Pomade"],
    ),
  ),

  // ---- 4. Combo Potong + Cat Warna ----
  ComboOrder(
    id: 4,
    date: "25-01-2026",
    packageName: "Combo Potong + Cat Warna",
    detail: OrderDetail(
      hairType: "Ikal",
      faceShape: "Bulat",
      hairCondition: "Normal",
      topModel: "Two Block",
      sideModel: "Low Fade",
      garis: "Ya",
      garisType: "Garis Lurus",
      kumisJenggot: "Rapikan Keduanya",
      keramas: "Ya",
      colors: ["Ash Grey"],
      coloringMethod: "Gradasi",
      finishing: ["Pomade"],
    ),
  ),

  // ---- 5. Combo Potong + Produk ----
  ComboOrder(
    id: 5,
    date: "01-02-2026",
    packageName: "Combo Potong + Produk",
    detail: OrderDetail(
      hairType: "Keriting",
      faceShape: "Kotak",
      hairCondition: "Berminyak",
      topModel: "French Crop",
      sideModel: "Burst Fade",
      garis: "Tidak",
      kumisJenggot: "Kumis Saja",
      keramas: "Ya",
      products: ["Hair Tonic"],
      finishing: ["Hair Tonic"],
    ),
  ),

  // ---- 6. Combo Cat Warna + Produk ----
  ComboOrder(
    id: 6,
    date: "05-02-2026",
    packageName: "Combo Cat Warna + Produk",
    detail: OrderDetail(
      colors: ["Silver", "Blue"],
      coloringMethod: "Highlight",
      products: ["Vitamin Rambut"],
      finishing: ["Powder"],
    ),
  ),

  // ---- 7. Combo Lengkap ----
  ComboOrder(
    id: 7,
    date: "10-02-2026",
    packageName: "Combo Lengkap",
    detail: OrderDetail(
      hairType: "Bergelombang",
      faceShape: "Heart",
      hairCondition: "Rontok",
      topModel: "Mullet",
      sideModel: "Drop Fade",
      garis: "Ya",
      garisType: "Custom",
      garisDescription: "Api Membara",
      kumisJenggot: "Jenggot Saja",
      keramas: "Ya",
      colors: ["Ash Grey", "Silver", "Purple"],
      coloringMethod: "Ombre",
      products: ["Pomade"],
      finishing: ["Pomade", "Hair Tonic"],
    ),
  ),

  // ---- 8. Single Potong Rambut ----
  SingleOrder(
    id: 8,
    date: "15-02-2026",
    packageName: "Single Potong Rambut",
    detail: OrderDetail(
      hairType: "Tipis",
      faceShape: "Oblong",
      hairCondition: "Rusak",
      topModel: "Two Block",
      sideModel: "High Fade",
      garis: "Ya",
      garisType: "Double Line",
      kumisJenggot: "Tidak",
      keramas: "Ya",
      finishing: ["Powder"],
    ),
  ),

  // ---- 9. Single Cat Warna ----
  SingleOrder(
    id: 9,
    date: "20-02-2026",
    packageName: "Single Cat Warna",
    detail: OrderDetail(
      colors: ["Ash Brown", "Milk Tea"],
      coloringMethod: "Balayage",
      finishing: ["Vitamin Rambut"],
    ),
  ),

  // ---- 10. Single Produk ----
  SingleOrder(
    id: 10,
    date: "25-02-2026",
    packageName: "Single Produk",
    detail: OrderDetail(
      products: ["Shampoo", "Conditioner"],
    ),
  ),

  // ---- 11. Combo Potong + Cat Warna ----
  ComboOrder(
    id: 11,
    date: "01-03-2026",
    packageName: "Combo Potong + Cat Warna",
    detail: OrderDetail(
      hairType: "Tebal",
      faceShape: "Oval",
      hairCondition: "Normal",
      topModel: "Two Block",
      sideModel: "High Taper",
      garis: "Ya",
      garisType: "Lightning",
      garisDescription: "Petir",
      kumisJenggot: "Rapikan Keduanya",
      keramas: "Ya",
      colors: ["Copper", "Golden Blonde"],
      coloringMethod: "Gradasi",
      finishing: ["Makarizo"],
    ),
  ),

  // ---- 12. Combo Lengkap ----
  ComboOrder(
    id: 12,
    date: "05-03-2026",
    packageName: "Combo Lengkap",
    detail: OrderDetail(
      hairType: "Lurus",
      faceShape: "Kotak",
      hairCondition: "Normal",
      topModel: "Slick Back",
      sideModel: "Low Fade",
      garis: "Ya",
      garisType: "Custom",
      garisDescription: "Bintang",
      kumisJenggot: "Rapikan Keduanya",
      keramas: "Ya",
      colors: ["Black", "Dark Brown", "Chocolate"],
      coloringMethod: "Full Color",
      products: ["Pomade", "Shampoo"],
      finishing: ["Pomade", "Powder"],
    ),
  ),

  // ---- 13. Combo Potong + Produk ----
  ComboOrder(
    id: 13,
    date: "10-03-2026",
    packageName: "Combo Potong + Produk",
    detail: OrderDetail(
      hairType: "Ikal",
      faceShape: "Diamond",
      hairCondition: "Kering",
      topModel: "Curtain Hair",
      sideModel: "Mid Taper",
      garis: "Ya",
      garisType: "Garis Lurus",
      kumisJenggot: "Kumis Saja",
      keramas: "Ya",
      products: ["Sabun Cuci Muka", "Hair Serum"],
      finishing: ["Vitamin Rambut"],
    ),
  ),

  // ---- 14. Combo Lengkap ----
  ComboOrder(
    id: 14,
    date: "15-03-2026",
    packageName: "Combo Lengkap",
    detail: OrderDetail(
      hairType: "Lurus",
      faceShape: "Bulat",
      hairCondition: "Normal",
      topModel: "Textured Crop",
      sideModel: "Burst Fade",
      garis: "Tidak",
      kumisJenggot: "Rapikan Keduanya",
      keramas: "Ya",
      colors: ["Pink", "Purple", "Sky Blue"],
      coloringMethod: "Hidden Color",
      products: ["Minyak Kemiri"],
      finishing: ["Makarizo"],
    ),
  ),

  // ---- 15. Combo Lengkap ----
  ComboOrder(
    id: 15,
    date: "20-03-2026",
    packageName: "Combo Lengkap",
    detail: OrderDetail(
      hairType: "Bergelombang",
      faceShape: "Heart",
      hairCondition: "Bercabang",
      topModel: "Pompadour",
      sideModel: "Low Fade",
      garis: "Ya",
      garisType: "Lightning",
      garisDescription: "Kilat",
      kumisJenggot: "Rapikan Keduanya",
      keramas: "Ya",
      colors: ["Rose Brown", "Milk Tea", "Smokey Grey"],
      coloringMethod: "Highlight",
      products: ["Hair Serum", "Conditioner"],
      finishing: ["Hair Tonic", "Powder"],
    ),
  ),
];
