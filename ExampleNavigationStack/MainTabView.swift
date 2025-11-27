//
//  ContentView.swift
//  ExampleNavigationStack
//
//  Created by 황재현 on 11/27/25.
//

import SwiftUI


/// 메인 탭 뷰
struct MainTabView: View {
    @StateObject private var router = AppRouter()
    
    var body: some View {
        TabView {
            // 홈 탭 뷰
            HomeTabView()
                // router 전역 객체 넘김
                .environmentObject(router)
                .tabItem {
                    Label("홈", systemImage: "house.fill")
                }
            // 탐색 탭 뷰
            ExploreTabView()
                // router 전역 객체 넘김
                .environmentObject(router)
                .tabItem {
                    Label("탐색", systemImage: "magnifyingglass")
                }
            // 설정 탭 뷰
            SettingTabView()
                .tabItem {
                    Label("설정", systemImage: "gearshape.fill")
                }
        }
    }
}

//#Preview {
//    ContentView()
//}
