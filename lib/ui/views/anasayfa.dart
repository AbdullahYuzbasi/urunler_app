import 'package:flutter/material.dart';
import 'package:urunler_app/data/entity/urunler.dart';
import 'package:urunler_app/ui/views/detay_sayfa.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {

  Future<List<Urunler>> urunleriYukle() async{
    var urunlerListesi = <Urunler>[];    //listeyi olustur ve icine urunleri ekle
    var u1 = Urunler(id: 1, ad: "Macbook Pro 14", resim: "bilgisayar.png", fiyat: 63000);
    var u2 = Urunler(id: 2, ad: "Rayban Club Master", resim: "gozluk.png", fiyat: 7000);
    var u3 = Urunler(id: 3, ad: "Sony ZX Series", resim: "kulaklik.png", fiyat: 41000);
    var u4 = Urunler(id: 4, ad: "Gio Armani", resim: "parfum.png", fiyat: 5200);
    var u5 = Urunler(id: 5, ad: "Casio X Series ", resim: "saat.png", fiyat: 25000);
    var u6 = Urunler(id: 6, ad: "Dyson V8 Series", resim: "supurge.png", fiyat: 43000);
    var u7 = Urunler(id: 7, ad: "Iphone 13", resim: "telefon.png", fiyat: 38000);

    urunlerListesi.add(u1);
    urunlerListesi.add(u2);
    urunlerListesi.add(u3);
    urunlerListesi.add(u4);
    urunlerListesi.add(u5);
    urunlerListesi.add(u6);
    urunlerListesi.add(u7);

    return urunlerListesi;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Urunler",style: TextStyle(color: Colors.white),
        ),
      ),
      body: FutureBuilder<List<Urunler>>(
          future:urunleriYukle(),
          builder: (context,snapshot){
            if(snapshot.hasData){          //snapshot ile veri var mi yok mu kontrol edilir ve varsa getirmesi istenir.
              var urunlerListesi = snapshot.data;   //veriler buraya atandi
              return ListView.builder(          //simdi ListView icinde verileri gostermeliyiz
                itemCount: urunlerListesi!.length,  //7 urun var
                itemBuilder: (context,index){     //sirayla 0,1,2,3,4,5,6 indexlerini getiricek
                  var urun = urunlerListesi[index];
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfa(urun: urun)));
                    },
                    child: Card(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SizedBox(
                                width: 128, height: 128,
                                child: Image.asset("resimler/${urun.resim}")),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(urun.ad),
                              SizedBox(height: 10,),
                              Text("${urun.fiyat} ₺",style: const TextStyle(fontSize: 20),
                              ),
                              SizedBox(height: 10,),
                              ElevatedButton(
                                  onPressed: (){
                                    print("${urun.ad} sepete eklendi.");
                                  },
                                  child: const Text("Sepete Ekle"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }else{
              return const Center(); //veri yoksa bos sayfa gostersin
            }
          }
      ),
    );
  }
}
















