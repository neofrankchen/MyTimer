//
//  SoundPlayer.swift
//  MyTimer
//
//  Created by Neo Frank on 2026/6/2.
//

import AVFoundation
import UIKit

final class SoundPlayer {
    private var audioPlayer: AVAudioPlayer?
    
    func playAlarmSound(){
        guard let soundAsset = NSDataAsset(name: "alarm") else {
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(data: soundAsset.data)
            audioPlayer?.numberOfLoops = -1
            audioPlayer?.play()
        } catch {
            print("音声を再生できませんでした")
        }
    }
    
    func stopAlarmSound(){
        audioPlayer?.stop()
        audioPlayer = nil
    }
}
