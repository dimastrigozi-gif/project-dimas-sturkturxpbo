// ======================================================

// MAIN - BARBERSHOP MANAGEMENT SYSTEM
// Entry point dan navigasi utama.

// Konsep struktur data 
// List
// Queue
// Stack
// Linear Search
// Bubble Sort

// ======================================================
import 'dart:io';
import 'barbershop_system.dart';

List<Order> histories = List.from(dummyHistories); // STRUKTUR DATA: LIST
// Menyimpan seluruh riwayat transaksi customer.
final HistorySearcher searcher = HistorySearcher();
final HistorySorter sorter = HistorySorter(); // ALGORITMA: BUBBLE SORT
// Digunakan untuk mengurutkan riwayat transaksi.
final QueueManager queueManager = QueueManager(); // STRUKTUR DATA: QUEUE
// Digunakan untuk mengelola antrian pelanggan dengan konsep FIFO.
final List<Review> reviews = [];
// Menyimpan seluruh review pelanggan.
String currentUser = "";
int nextId = 16;

void main() {
  print("");
  print("============================================");
  print("  BARBERSHOP MANAGEMENT SYSTEM");
  print("============================================");
  print("");

  login();
}

// ======================================================
// LOGIN
// ======================================================

void login() {
  print("--------------------------------------------");
  print("  LOGIN");
  print("--------------------------------------------");
  print("");

  stdout.write("  Username: ");
  String username = stdin.readLineSync()?.trim() ?? "";

  stdout.write("  Password: ");
  String password = stdin.readLineSync()?.trim() ?? "";

  print("");

  if (username == "dimastri" && password == "2006") {
    currentUser = username;
    print("  Login berhasil! Selamat datang, $username.");
    dashboard();
  } else {
    print("  Login gagal! Username atau password salah.");
    login();
  }
}

// ======================================================
// DASHBOARD
// ======================================================

void dashboard() {
  while (true) {
    print("");
    print("============================================");
    print("  DASHBOARD");
    print("============================================");
    print("  1. Ambil Riwayat");
    print("  2. Pemilihan Baru");
    print("  3. Keluar");
    print("");

    stdout.write("  Pilih (1-3): ");
    String? p = stdin.readLineSync()?.trim();

    if (p == "1") {
      menuRiwayat();
    } else if (p == "2") {
      pemilihanBaru();
    } else if (p == "3") {
      print("\n  Terima kasih!");
      break;
    }
  }
}

// ======================================================
// MENU RIWAYAT
// ======================================================

void menuRiwayat() {
  while (true) {
    print("");
    print("============================================");
    print("  RIWAYAT");
    print("============================================");
    print("  Total: ${histories.length} riwayat\n");
    print("  1. Cari Riwayat (Linear Search)");
    print("  2. Urutkan Riwayat (Bubble Sort)");
    print("  3. Tampilkan Semua");
    print("  4. Kembali");
    print("");

    stdout.write("  Pilih (1-4): ");
    String? p = stdin.readLineSync()?.trim();

    if (p == "1") {
      cariRiwayat();
    } else if (p == "2") {
      urutkanRiwayat();
    } else if (p == "3") {
      tampilkanSemua();
    } else if (p == "4") {
      break;
    }
  }
}

// ======================================================
// CARI RIWAYAT - LINEAR SEARCH
// ======================================================

void cariRiwayat() {
  print("");
  print("============================================");
  print("  CARI RIWAYAT - LINEAR SEARCH");
  print("============================================");
  print("");

  stdout.write("  Kata kunci: ");
  String keyword = stdin.readLineSync()?.trim() ?? "";
  if (keyword.isEmpty) return;

  // Linear search // ALGORITMA: LINEAR SEARCH
// Mencari data riwayat satu per satu sampai ditemukan.
  List<Order> hasil = searcher.cari(histories, keyword);
  //Digunakan untuk hasil pencarian. Memanggil algoritma Linear Search. baris 134
  if (hasil.isEmpty) {
    print("\n  Tidak ditemukan.\n");
    return;
  }

  print("\n  Ditemukan ${hasil.length} riwayat:\n");
  for (var h in hasil) {
    print("  #${h.id} | ${h.date} | ${h.packageName}");
  }
  print("");

  pilihRiwayat(hasil);
}

// ======================================================
// URUTKAN RIWAYAT - BUBBLE SORT
// ======================================================

void urutkanRiwayat() {
  print("");
  print("============================================");
  print("  URUTKAN - BUBBLE SORT");
  print("============================================");
  print("  1. Terlama ke Terbaru");
  print("  2. Terbaru ke Terlama");
  print("");

  stdout.write("  Pilih (1-2): ");
  String? p = stdin.readLineSync()?.trim();
  
  // ALGORITMA: BUBBLE SORT
  // Mengurutkan riwayat dari terbaru ke terlama.
  List<Order> hasil;
  //Digunakan untuk hasil sorting. arabaris 166
  if (p == "1") {
    // baris 168 - hingga 170 bubble sort
    hasil = sorter.urutkanTerlama(histories);
  } else if (p == "2") {
    hasil = sorter.urutkanTerbaru(histories);
  } else {
    return;
  }

  print("\n  Hasil:\n");
  for (var h in hasil) {
    print("  #${h.id} | ${h.date} | ${h.packageName}");
  }
  print("");

  pilihRiwayat(hasil);
}

// ======================================================
// TAMPILKAN SEMUA
// ======================================================

void tampilkanSemua() {
  print("");
  for (var h in histories) {
    print("  #${h.id} | ${h.date} | ${h.packageName}");
  }
  print("");
  pilihRiwayat(histories);
}

// ======================================================
// PILIH DAN PROSES RIWAYAT
// ======================================================

void pilihRiwayat(List<Order> daftar) {
  stdout.write("  Pilih nomor riwayat (0 batal): ");
  String? input = stdin.readLineSync()?.trim();
  int? id = int.tryParse(input ?? "");
  if (id == null || id == 0) return;

  Order? selected;
  for (var h in daftar) // ALGORITMA: LINEAR SEARCH
// Menelusuri data satu per satu untuk mencari ID yang dipilih.
   {
    if (h.id == id) { selected = h; break; }
  }
  if (selected == null) { print("  Tidak ditemukan."); return; }

  selected.tampilkanDetail();
  tampilkanRincian(selected);

  print("");
  print("  1. Gunakan Riwayat Ini");
  print("  2. Batal");
  stdout.write("  Pilih (1-2): ");
  String? p = stdin.readLineSync()?.trim();

  if (p == "1") {
    prosesKeAntrian(selected.packageName, selected.detail);
  }
}

// ======================================================
// PEMILIHAN BARU
// ======================================================

void pemilihanBaru() {
  print("");
  print("============================================");
  print("  PEMILIHAN BARU");
  print("============================================");
  print("  Pilih paket:");
  print("  1. Single (1 layanan)");
  print("  2. Combo (2-3 layanan)\n");

  stdout.write("  Pilih (1-2): ");
  String? paket = stdin.readLineSync()?.trim();

  String packageName = "";
  List<String> services = []; // ALGORITMA: LINEAR SEARCH
   // Menelusuri data satu per satu untuk mencari ID yang dipilih.
  //Menyimpan layanan yang dipilih.
  if (paket == "1") {
    print("\n  Pilih layanan:");
    print("  1. Potong Rambut");
    print("  2. Cat Warna");
    print("  3. Beli Produk\n");
    stdout.write("  Pilih (1-3): ");

    String? l = stdin.readLineSync()?.trim();
    if (l == "1") { packageName = "Single Potong Rambut"; services.add("Potong Rambut"); }
    else if (l == "2") { packageName = "Single Cat Warna"; services.add("Cat Warna"); }
    else if (l == "3") { packageName = "Single Produk"; services.add("Beli Produk"); }
    else { print("  Invalid."); return; }
  } else if (paket == "2") {
    print("\n  Pilih combo:");
    print("  A. Potong Rambut + Cat Warna");
    print("  B. Cat Warna + Beli Produk");
    print("  C. Potong Rambut + Beli Produk");
    print("  D. Potong Rambut + Cat Warna + Beli Produk\n");
    stdout.write("  Pilih (A/B/C/D): ");

    String? c = stdin.readLineSync()?.trim().toUpperCase();
    if (c == "A") { packageName = "Combo Potong + Cat Warna"; services.addAll(["Potong Rambut", "Cat Warna"]); }
    else if (c == "B") { packageName = "Combo Cat Warna + Produk"; services.addAll(["Cat Warna", "Beli Produk"]); }
    else if (c == "C") { packageName = "Combo Potong + Produk"; services.addAll(["Potong Rambut", "Beli Produk"]); }
    else if (c == "D") { packageName = "Combo Lengkap"; services.addAll(["Potong Rambut", "Cat Warna", "Beli Produk"]); }
    else { print("  Invalid."); return; }
  } else {
    return;
  }

  OrderDetail detail = isiForm(services);
  int id = nextId++;
  String today = _today();

  Order newOrder;
  if (paket == "1") {
    newOrder = SingleOrder(
      id: id, date: today, packageName: packageName, detail: detail,
    );
  } else {
    newOrder = ComboOrder(
      id: id, date: today, packageName: packageName, detail: detail,
    );
  }

  print("\n  Pesanan #$id dibuat! Status: PENDING\n");
  validasiBarber(newOrder);
}

// ======================================================
// ISI FORM
// ======================================================

OrderDetail isiForm(List<String> services) {
  String hairType = "-", faceShape = "-", hairCondition = "-";
  String topModel = "-", sideModel = "-";
  String garis = "-", garisType = "-", garisDescription = "-";
  String kumisJenggot = "-", keramas = "-";
  String coloringMethod = "-";
  List<String> colors = [], products = [], finishing = [];// STRUKTUR DATA: LIST
// Menyimpan data warna, produk dan finishing.

  bool potong = services.contains("Potong Rambut");
  bool warna = services.contains("Cat Warna");
  bool produk = services.contains("Beli Produk");

  if (potong) {
    print("\n=== FORM POTONG RAMBUT ===");
    hairType = _pilih("Jenis Rambut", jenisRambutList);
    faceShape = _pilih("Bentuk Wajah", bentukWajahList);
    hairCondition = _pilih("Kondisi Rambut", kondisiRambutList);
    topModel = _pilih("Model Atas", modelAtasList);
    sideModel = _pilih("Model Samping", modelSampingList);

    print("\n  Garis:");
    print("  1. Tidak");
    print("  2. Ya");
    stdout.write("  Pilih (1-2): ");
    if ((stdin.readLineSync()?.trim()) == "2") {
      garis = "Ya";
      garisType = _pilih("Jenis Garis", jenisGarisList);
      if (garisType == "Custom") {
        stdout.write("  Deskripsi: ");
        //1.Menyimpan warna rambut. 2.Menyimpan produk. 3.Menyimpan finishing. baris 328
        garisDescription = stdin.readLineSync()?.trim() ?? "-";
        if (garisDescription.isEmpty) garisDescription = "-";
      }
    } else {
      garis = "Tidak";
    }

    kumisJenggot = _pilih("Kumis & Jenggot", kumisJenggotList);
    print("\n  Keramas (gratis):");
    print("  1. Ya");
    print("  2. Tidak");
    stdout.write("  Pilih (1-2): ");
    keramas = (stdin.readLineSync()?.trim() == "2") ? "Tidak" : "Ya";
  }

  if (warna) {
    print("\n=== FORM CAT WARNA ===");
    stdout.write("  Jumlah warna (1-3): ");
    int jml = int.tryParse(stdin.readLineSync()?.trim() ?? "") ?? 1;
    if (jml < 1) jml = 1;
    if (jml > 3) jml = 3;

    for (int w = 1; w <= jml; w++) {
      print("\n  Warna ke-$w:");
      print("  1. Natural  2. Korean  3. Anime  4. Fashion");
      stdout.write("  Pilih kategori (1-4): ");
      String? kat = stdin.readLineSync()?.trim();
      List<String> list = (kat == "1") ? warnaNatural :
                          (kat == "2") ? warnaKorean :
                          (kat == "3") ? warnaAnime :
                          (kat == "4") ? warnaFashion : semuaWarna;
      colors.add(_pilih("Warna", list));
    }
    coloringMethod = _pilih("Teknik Pewarnaan", teknikPewarnaan);
  }

  if (produk) {
    print("\n=== FORM PRODUK ===");
    print("  Nomor dipisah koma (contoh: 1,3,5) atau 0 jika tidak ada.\n");
    for (int i = 0; i < daftarProduk.length; i++) {
      print("  ${i + 1}. ${daftarProduk[i]}");
    }
    stdout.write("\n  Pilihan: ");
    String? p = stdin.readLineSync()?.trim() ?? "";
    if (p != "0" && p.isNotEmpty) {
      for (var n in p.split(",")) {
        int? idx = int.tryParse(n.trim());
        if (idx != null && idx >= 1 && idx <= daftarProduk.length) {
          products.add(daftarProduk[idx - 1]);
        }
      }
    }
  }

  if (potong || warna) {
    print("\n=== FORM FINISHING ===");
    print("  Nomor dipisah koma atau 0 jika tidak ada.\n");
    for (int i = 0; i < daftarFinishing.length; i++) {
      print("  ${i + 1}. ${daftarFinishing[i]}");
    }
    stdout.write("\n  Pilihan: ");
    String? p = stdin.readLineSync()?.trim() ?? "";
    if (p != "0" && p.isNotEmpty) {
      for (var n in p.split(",")) {
        int? idx = int.tryParse(n.trim());
        if (idx != null && idx >= 1 && idx <= daftarFinishing.length) {
          finishing.add(daftarFinishing[idx - 1]);
        }
      }
    }
  }

  return OrderDetail(
    hairType: hairType, faceShape: faceShape, hairCondition: hairCondition,
    topModel: topModel, sideModel: sideModel,
    garis: garis, garisType: garisType, garisDescription: garisDescription,
    kumisJenggot: kumisJenggot, keramas: keramas,
    colors: colors, coloringMethod: coloringMethod,
    products: products, finishing: finishing,
  );
}

// ======================================================
// VALIDASI BARBER
// ======================================================

void validasiBarber(Order order) {
  print("\n--------------------------------------------");
  print("  VALIDASI BARBER");
  print("--------------------------------------------\n");

  order.tampilkanDetail();

  print("\n  1. APPROVED");
  print("  2. REVISI\n");
  stdout.write("  Pilih (1-2): ");
  String? p = stdin.readLineSync()?.trim();

  if (p == "1") {
    order.status = StatusPesanan.approved;
    print("\n  Disetujui! Masuk antrian...\n");
    String no = queueManager.enqueue(currentUser, order);
    print("  Nomor Antrian: $no\n");
    transaksi(order);
  } else if (p == "2") {
    order.status = StatusPesanan.revisi;
    revisi(order);
  }
}

// ======================================================
// REVISI + STACK (UNDO)
// ======================================================

void revisi(Order order) {
  RevisionStack stack = RevisionStack(); // STRUKTUR DATA: STACK
// Digunakan untuk menyimpan riwayat revisi agar dapat melakukan Undo.

  print("\n  Bagian yang perlu direvisi:\n");
  List<String> options = [];
  if (order.packageName.contains("Potong")) options.add("Potong");
  if (order.packageName.contains("Warna") || order.packageName.contains("Cat")) options.add("Cat Warna");
  if (order.packageName.contains("Produk") || order.packageName.contains("Lengkap")) options.add("Produk");

  for (int i = 0; i < options.length; i++) {
    print("  ${i + 1}. ${options[i]}");
  }
  stdout.write("\n  Nomor (pisah koma): ");
  String? input = stdin.readLineSync()?.trim() ?? "";

  // Simpan state sebelum revisi (Stack)
  stack.pushState(order.detail); // OPERASI STACK: PUSH
  // Menyimpan kondisi sebelum direvisi.

  for (var n in input.split(",")) {
    int? idx = int.tryParse(n.trim());
    if (idx == null || idx < 1 || idx > options.length) continue;
    String bagian = options[idx - 1];

    if (bagian == "Potong") {
      order.detail.topModel = _pilih("Model Atas Baru", modelAtasList);
      order.detail.sideModel = _pilih("Model Samping Baru", modelSampingList);
    } else if (bagian == "Cat Warna") {
      stdout.write("  Jumlah warna baru: ");
      int jml = int.tryParse(stdin.readLineSync()?.trim() ?? "") ?? 1;
      List<String> baru = [];
      for (int w = 1; w <= jml; w++) {
        baru.add(_pilih("Warna ke-$w", semuaWarna));
      }
      order.detail.colors = baru;
    } else if (bagian == "Produk") {
      print("\n  Pilih produk baru:");
      for (int i = 0; i < daftarProduk.length; i++) {
        print("  ${i + 1}. ${daftarProduk[i]}");
      }
      stdout.write("  Nomor (pisah koma, 0 hapus): ");
      String? pilih = stdin.readLineSync()?.trim() ?? "";
      if (pilih == "0") {
        order.detail.products = [];
      } else {
        List<String> baru = [];
        for (var n2 in pilih.split(",")) {
          int? idx2 = int.tryParse(n2.trim());
          if (idx2 != null && idx2 >= 1 && idx2 <= daftarProduk.length) {
            baru.add(daftarProduk[idx2 - 1]);
          }
        }
        order.detail.products = baru;
      }
    }
  }

  print("\n  Ingin undo? (Stack)");
  print("  1. Ya, undo");
  print("  2. Tidak\n");
  stdout.write("  Pilih (1-2): ");
  if ((stdin.readLineSync()?.trim()) == "1" && stack.canUndo) {
    OrderDetail? prev = stack.undo(); // OPERASI STACK: POP / UNDO
// Mengembalikan data ke kondisi sebelumnya.
    if (prev != null) {
      order.detail = prev;
      print("  Undo berhasil!\n");
    }
  }

  print("  Kembali ke validasi...\n");
  validasiBarber(order);
}

// ======================================================
// ANTRIAN & TRANSAKSI (dari riwayat)
// ======================================================

void prosesKeAntrian(String packageName, OrderDetail detail) {
  int id = nextId++;
  String today = _today();

  Order order;
  if (packageName.startsWith("Single")) {
    order = SingleOrder(id: id, date: today, packageName: packageName, detail: detail);
  } else {
    order = ComboOrder(id: id, date: today, packageName: packageName, detail: detail);
  }
  order.status = StatusPesanan.approved;

  String no = queueManager.enqueue(currentUser, order); // OPERASI QUEUE: ENQUEUE
// Menambahkan pelanggan ke antrian.
  print("\n  Nomor Antrian: $no\n");
  transaksi(order);
}

// ======================================================
// TRANSAKSI
// ======================================================

void transaksi(Order order) {
  print("============================================");
  print("  TRANSAKSI");
  print("============================================");

  order.tampilkanDetail();
  tampilkanRincian(order);

  print("\n  Metode Pembayaran:");
  print("  1. Cash");
  print("  2. QRIS\n");
  stdout.write("  Pilih (1-2): ");

  if ((stdin.readLineSync()?.trim()) == "2") {
    print("  Pembayaran QRIS.");
  } else {
    print("  Pembayaran Cash.");
  }

  order.status = StatusPesanan.selesai;

  // Simpan ke riwayat
  Order historyOrder = (order is SingleOrder)
      ? SingleOrder(id: order.id, date: order.date, packageName: order.packageName, detail: order.detail)
      : ComboOrder(id: order.id, date: order.date, packageName: order.packageName, detail: order.detail);

  histories.add(historyOrder);
  queueManager.dequeue(); // OPERASI QUEUE: DEQUEUE
// Menghapus pelanggan yang sudah selesai dilayani.

  print("\n  LUNAS - Rp ${order.hitungTotal().toInt()}\n");
  formReview();
}

// ======================================================
// REVIEW
// ======================================================

void formReview() {
  print("============================================");
  print("  REVIEW");
  print("============================================\n");

  stdout.write("  Rating (1-5): ");
  int rating = int.tryParse(stdin.readLineSync()?.trim() ?? "") ?? 5;
  if (rating < 1) rating = 1;
  if (rating > 5) rating = 5;

  stdout.write("  Komentar: ");
  String komentar = stdin.readLineSync()?.trim() ?? "";

  Review review = Review(customerName: currentUser, rating: rating, komentar: komentar);
  reviews.add(review);

  print("\n  Terima kasih!\n");
  review.tampilkan();
  print("\n============================================");
  print("  SELESAI");
  print("============================================\n");
}

// ======================================================
// HELPER
// ======================================================

String _pilih(String label, List<String> list) {
  print("\n  $label:");
  for (int i = 0; i < list.length; i++) {
    print("  ${i + 1}. ${list[i]}");
  }
  while (true) {
    stdout.write("  Pilih (1-${list.length}): ");
    String? input = stdin.readLineSync()?.trim();
    int? idx = int.tryParse(input ?? "");
    if (idx != null && idx >= 1 && idx <= list.length) {
      return list[idx - 1];
    }
  }
}

String _today() {
  DateTime n = DateTime.now();
  return "${n.day.toString().padLeft(2, '0')}-"
         "${n.month.toString().padLeft(2, '0')}-"
         "${n.year}";
}
