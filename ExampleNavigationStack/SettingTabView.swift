//
//  SettingTabView.swift
//  ExampleNavigationStack
//
//  Created by 황재현 on 11/27/25.
//

import SwiftUI


/// 세팅 탭 뷰
/// 단일화면으로 구현하기에 navigation 필요없음
struct SettingTabView: View {
    
    var body: some View {
        NavigationStack {
            Form {
                Section("계정") {
                    Toggle("알림 받기", isOn: .constant(true))
                    NavigationLink("내 정보 보기") {
                        Text("내 정보")
                    }
                }
            }
            .navigationTitle("설정")
        }
    }
}

//#Preview {
//    SettingTabView()
//}
