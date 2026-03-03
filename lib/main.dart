import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(SongWd());
}

class SongWd extends StatelessWidget {
  const SongWd({super.key});
  Expanded expandedSong(int n){
    final AudioPlayer player = AudioPlayer();
    return
      Expanded(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.music_note,color: Colors.white),
              ElevatedButton(
                onPressed: () {
                  player.play(AssetSource('music-$n.mp3'));
                },
                child: Text('Song->$n'),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      player.pause();
                    },
                    child: Text('Pause'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      player.stop();
                    },
                    child: Text('Stop'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  }
  SizedBox box(){
    return SizedBox(
      height: 20,
      width: 200,
      child: Divider(
        color: Colors.white,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            "Songs",
            style: TextStyle(color: Colors.black),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            for(int i=1;i<=7;i++)...[
              expandedSong(i),
              if(i<7)box(),
            ],
          ],
        ),
      ),
    );
  }
}