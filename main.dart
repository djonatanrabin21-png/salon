import 'dart:io';

// ==========================================
// 1. CLASS & MIXIN (Disatukan dalam 1 file)
// ==========================================
abstract class Perawatan {
  int _id;
  String _nama;
  double _tarif;

  Perawatan({required int id, required String nama, required double tarif})
      : _id = id,
        _nama = nama,
        _tarif = tarif;

  int get getid => _id;
  String get getnama => _nama;
  double get gettarif => _tarif;
}

mixin DiskonPelajar {
  double _tarifPelajar = 0;

  double hitungDiskonPelajar(int persen, double tarif) {
    return tarif - (tarif * persen / 100);
  }

  double get gettarifpelajar => _tarifPelajar;
  set settarifpelajar(double val) => _tarifPelajar = val;
}

class PerawatanRambut extends Perawatan with DiskonPelajar {
  String _jenis;

  PerawatanRambut({
    required super.id,
    required super.nama,
    required super.tarif,
    required String jenis,
  }) : _jenis = jenis;

  String get getjenis => _jenis;
}

class PerawatanWajah extends Perawatan {
  String _tipeKulit;

  PerawatanWajah({
    required super.id,
    required super.nama,
    required super.tarif,
    required String tipeKulit,
  }) : _tipeKulit = tipeKulit;

  String get gettipekulit => _tipeKulit;
}

// ==========================================
// 2. PROGRAM UTAMA (main.dart)
// ==========================================
List<Perawatan> daftarPerawatan = [];
int nomor = 1;

void main() {
  while (true) {
    tampilmenu();
    stdout.write("Pilih menu (1/2/3): ");
    switch (stdin.readLineSync()) {
      case '1':
        tambahperawatan();
        break;
      case '2':
        lihatperawatan();
        break;
      case '3':
        hapusperawatan();
        break;
      default:
        print("Pilihan tidak valid.");
    }
    print("");
  }
}

void tampilmenu() {
  print("--Salon Cantik Jelita--");
  print("(1) Tambah Layanan");
  print("(2) Lihat Layanan");
  print("(3) Hapus Layanan");
}

void tambahperawatan() {
  print("\n(1) Perawatan Rambut | (2) Perawatan Wajah");
  stdout.write("Pilih jenis: ");
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    stdout.write("Nama Layanan: ");
    String nama = stdin.readLineSync() ?? "";
    stdout.write("Tarif: ");
    double tarif = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Jenis (1. Potong / 2. Creambath): ");
    String? j = stdin.readLineSync();
    String jenisRambut = (j == '1') ? 'Potong' : (j == '2' ? 'Creambath' : '');

    stdout.write("Apakah pelanggan pelajar? (ya/tidak): ");
    String? isPelajar = stdin.readLineSync()?.toLowerCase();
    int persen = 0;
    if (isPelajar == 'ya') {
      stdout.write("Diskon pelajar (tanpa %): ");
      persen = int.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    }

    var item = PerawatanRambut(
        id: nomor, nama: nama, tarif: tarif, jenis: jenisRambut);
    if (persen > 0) {
      item.settarifpelajar = item.hitungDiskonPelajar(persen, tarif);
    }
    daftarPerawatan.add(item);
    nomor++;
    print("Layanan berhasil ditambahkan");
  } else if (jenis == '2') {
    stdout.write("Nama Layanan: ");
    String nama = stdin.readLineSync() ?? "";
    stdout.write("Tarif: ");
    double tarif = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Tipe Kulit (contoh: Berminyak/Kering): ");
    String tipe = stdin.readLineSync() ?? "";

    daftarPerawatan.add(
        PerawatanWajah(id: nomor, nama: nama, tarif: tarif, tipeKulit: tipe));
    nomor++;
    print("Layanan berhasil ditambahkan");
  }
}

void lihatperawatan() {
  if (daftarPerawatan.isEmpty) {
    print("Daftar layanan masih kosong");
    return;
  }
  for (int i = 0; i < daftarPerawatan.length; i++) {
    var el = daftarPerawatan[i];
    if (el is PerawatanRambut) {
      String infoDiskon = el.gettarifpelajar > 0
          ? "${el.gettarifpelajar}"
          : "Tidak ada Diskon";
      print(
          "${i + 1}. id : ${el.getid} | ${el.getnama} | ${el.gettarif} | ${el.getjenis} | $infoDiskon");
    } else if (el is PerawatanWajah) {
      print(
          "${i + 1}. id : ${el.getid} | ${el.getnama} | ${el.gettarif} | ${el.gettipekulit}");
    }
  }
}

void hapusperawatan() {
  lihatperawatan();
  if (daftarPerawatan.isEmpty) return;

  stdout.write("Masukkan ID layanan yang ingin dihapus: ");
  int? idCari = int.tryParse(stdin.readLineSync() ?? "");
  int idx = daftarPerawatan.indexWhere((el) => el.getid == idCari);

  if (idx == -1) {
    print("Layanan tidak ada dalam list");
  } else {
    stdout.write(
        "Apakah Anda yakin hapus layanan ${daftarPerawatan[idx].getnama}? (ya/tidak): ");
    if (stdin.readLineSync()?.toLowerCase() == 'ya') {
      daftarPerawatan.removeAt(idx);
      print("Layanan berhasil dihapus");
    } else {
      print("Layanan tidak jadi dihapus");
    }
  }
}
