import 'dart:convert';

PegawaiModel pegawaiModelFromJson(String str) =>
    PegawaiModel.fromJson(json.decode(str));

String pegawaiModelToJson(PegawaiModel data) => json.encode(data.toJson());

class PegawaiModel {
  final int id;
  final String nip;
  final String namaLengkap;
  final String jabatan;
  final String jenisKelamin;
  final String namaGolongan;
  final String namaPangkat;
  final String unitKerja;
  final String skpd;
  final String alamatLengkap;

  PegawaiModel({
    required this.id,
    required this.nip,
    required this.namaLengkap,
    required this.jabatan,
    required this.jenisKelamin,
    required this.namaGolongan,
    required this.namaPangkat,
    required this.unitKerja,
    required this.skpd,
    required this.alamatLengkap,
  });

  factory PegawaiModel.fromJson(Map<String, dynamic> json) => PegawaiModel(
    id: json["id"],
    nip: json["nip"],
    namaLengkap: json["nama_lengkap"],
    jabatan: json["jabatan"],
    jenisKelamin: json["jenis_kelamin"],
    namaGolongan: json["nama_golongan"],
    namaPangkat: json["nama_pangkat"],
    unitKerja: json["unit_kerja"],
    skpd: json["skpd"],
    alamatLengkap: json["alamat_lengkap"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nip": nip,
    "nama_lengkap": namaLengkap,
    "jabatan": jabatan,
    "jenis_kelamin": jenisKelamin,
    "nama_golongan": namaGolongan,
    "nama_pangkat": namaPangkat,
    "unit_kerja": unitKerja,
    "skpd": skpd,
    "alamat_lengkap": alamatLengkap,
  };
}
