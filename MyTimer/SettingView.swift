//
//  SettingView.swift
//  MyTimer
//
//  Created by Neo Frank on 2026/5/11.
//

import SwiftUI

struct SettingView: View {
    @AppStorage("timer_mode") var timerMode = 1
    
    var isDeveloperMode: Binding<Bool> {
        Binding {
            timerMode == 1
        } set: { newValue in
            timerMode = newValue ? 1 : 0
        }
    }
    
    var modeTitle: String {
        timerMode == 1 ? "開発者モード" : "ユーザーモード"
    }
    
    var modeTimeText: String {
        timerMode == 1 ? "集中 5秒 / 休憩 3秒" : "集中 25分 / 休憩 5分"
    }
    
    var body: some View{
        ZStack {
            Color.backgroundSetting
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer()
                
                VStack(spacing: 12) {
                    Text(modeTitle)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(modeTimeText)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                
                Toggle("開発者モード", isOn: isDeveloperMode)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .tint(.teal)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 18)
                    .background(Color.white.opacity(0.75))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .padding(.horizontal, 32)
                
                Spacer()
            }
        }
    }
}

#Preview {
    SettingView()
}
