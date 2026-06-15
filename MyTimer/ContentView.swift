//
//  ContentView.swift
//  MyTimer
//
//  Created by Neo Frank on 2026/5/11.
//

import SwiftUI

struct ContentView: View {
    @State var timerHandler: Timer?
    
    @State var count = 0
    
    @State var timerValue = 5
    
    @AppStorage("timer_mode") var timerMode = 1
    
    @State var isShowAlert = false
    
    @State var alertMessage = "お疲れさま！休憩しましょう"
    
    @State var soundPlayer = SoundPlayer()
    
    @State var isBreakTime = false
    
    var remainingSeconds: Int {
        max(timerValue - count, 0)
    }
    
    var backgroundColor: Color {
        isBreakTime ? Color.orange.opacity(0.24) : Color.teal.opacity(0.28)
    }
    
    var body: some View {
        NavigationStack{
            ZStack{
                Image(.backgroundTimer2)
                    .resizable()
                    .ignoresSafeArea()
                    .scaledToFill()
                
                backgroundColor
                    .ignoresSafeArea()
                    .animation(.easeInOut(duration: 0.35), value: isBreakTime)
                
                Text("26cm0121 陳炳晟")
                    .font(.subheadline)
                    .foregroundStyle(.black.opacity(0.8))
                    .padding(.top, 12)
                    .padding(.leading, 16)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack(spacing: 34){
                    VStack(spacing: 14){
                        HStack(alignment: .firstTextBaseline, spacing: 10){
                            Text("残り")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundStyle(.black)
                            
                            Text("\(remainingSeconds)")
                                .font(.system(size: 64, weight: .bold, design: .rounded))
                                .monospacedDigit()
                                .minimumScaleFactor(0.7)
                                .lineLimit(1)
                                .foregroundStyle(.black)
                                .frame(width: 190, height: 80)
                                .contentTransition(.numericText(countsDown: true))
                                .animation(.easeInOut(duration: 0.35), value: remainingSeconds)
                            
                            Text("秒")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundStyle(.black)
                        }
                        .offset(y: -40)
                    }
                    
                    HStack(spacing: 16){
                        Button {
                            timerHandler?.invalidate()
                            count = 0
                            timerValue = timerMode == 0 ? 1500 : 5
                            isBreakTime = false
                            alertMessage = "お疲れさま！休憩しましょう"
                            startTimer()
                        } label: {
                            Text("集中")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 68)
                                .background(Color.teal)
                                .clipShape(RoundedRectangle(cornerRadius: 22))
                                .shadow(color: .black.opacity(0.22), radius: 6, x: 0, y: 4)
                        }
                        
                        Button {
                            timerHandler?.invalidate()
                            count = 0
                            timerValue = timerMode == 0 ? 300 : 3
                            isBreakTime = true
                            alertMessage = "休憩終了です！"
                            startTimer()
                            
                        } label: {
                            Text("休憩")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 68)
                                .background(Color.orange)
                                .clipShape(RoundedRectangle(cornerRadius: 22))
                                .shadow(color: .black.opacity(0.22), radius: 6, x: 0, y: 4)
                        }
                    }
                    .frame(maxWidth: 330)
                    .offset(y: 80)
                }
                .padding(.horizontal, 24)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        SettingView()
                    } label: {
                        Text("モード設定")
                    }
                }
            }
            .alert(alertMessage, isPresented:  $isShowAlert) {
                Button("OK") {
                    soundPlayer.stopAlarmSound()
                    print("OKがタップされました")
                }
            }
        }
    }
    
    func countDownTimer(){
        count += 1
        
        if timerValue - count <= 0 {
            timerHandler?.invalidate()
            soundPlayer.playAlarmSound()
            isShowAlert = true
        }
    }
    
    func startTimer(){
        if let timerHandler{
            if timerHandler.isValid == true {
                return
            }
        }
        if timerValue - count <= 0{
            count = 0
        }
        timerHandler = Timer.scheduledTimer(withTimeInterval: 1, repeats: true){_ in
            
            Task{ @MainActor in
            countDownTimer()
        }
        }
    }
}


#Preview {
    ContentView()
}
