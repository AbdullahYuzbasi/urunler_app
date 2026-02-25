import 'package:flutter/material.dart';
import '../../data/entity/urunler.dart';

class DetaySayfa extends StatefulWidget {
  Urunler urun;
  DetaySayfa({required this.urun});

  @override
  State<DetaySayfa> createState() => _DetaySayfaState();
}

class _DetaySayfaState extends State<DetaySayfa> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text( widget.urun.ad,       //diger sayfadaki veriye olusacagiz. WIDGET sayesinde
        style: TextStyle(color: Colors.white,),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset("resimler/${widget.urun.resim}"),    //widget => urun nesnesi(urunler classindan olusturmustuk, bu sayfada) => belirtilen ozellik
            Text("${widget.urun.fiyat} ₺",style: const TextStyle(fontSize: 50),),
          ],
        ),
      ),
    );
  }
}
