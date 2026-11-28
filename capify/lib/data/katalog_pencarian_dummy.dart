import '../models/album.dart';
import '../models/feed_beranda.dart';
import '../models/lagu.dart';
import '../services/feed_service.dart';
import 'album_dummy.dart';

List<Lagu> kumpulkanLaguKatalog() {
  FeedBeranda katalogContoh = FeedService.ubahJsonKeFeed(
    FeedService.responsServerDummy,
  );
  return [
    for (List<Lagu> isiGenre in katalogContoh.laguPerGenre.values) ...isiGenre,
  ];
}

Album? cariAlbumDariLagu(Lagu lagu) {
  String penyanyiLagu = lagu.penyanyi.toLowerCase();
  String judulLagu = lagu.judul.toLowerCase();
  Album? albumPenyanyiSama;

  for (Album album in daftarAlbumTersimpanDummy) {
    if (album.penyanyi.toLowerCase() != penyanyiLagu) continue;
    if (album.judul.toLowerCase() == judulLagu) return album;
    albumPenyanyiSama ??= album;
  }
  return albumPenyanyiSama;
}

List<String> susunSaranPenyanyiDummy({int batasSaran = 8}) {
  return kumpulkanLaguKatalog()
      .map((lagu) => lagu.penyanyi)
      .toSet()
      .take(batasSaran)
      .toList();
}

List<String> susunKamusSaranDummy() {
  return {
    for (Lagu lagu in kumpulkanLaguKatalog()) ...[lagu.judul, lagu.penyanyi],
    for (Album album in daftarAlbumTersimpanDummy) album.judul,
  }.toList();
}
