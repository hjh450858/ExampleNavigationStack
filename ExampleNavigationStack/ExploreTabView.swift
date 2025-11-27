//
//  ExploreTabView.swift
//  ExampleNavigationStack
//
//  Created by 황재현 on 11/27/25.
//

import SwiftUI

/// 탐색 탭 뷰
struct ExploreTabView: View {
    // 공유 객체
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        NavigationStack(path: $router.explorePath) {
            VStack(spacing: 16) {
                Button("A의 프로필 이동") {
                    router.explorePath.append(.profile(name: "A"))
                }
                Button("B의 프로필 이동") {
                    router.explorePath.append(.profile(name: "B"))
                }
                Button("C의 프로필 이동") {
                    router.explorePath.append(.profile(name: "C"))
                }
                Button("D의 프로필 이동") {
                    router.explorePath.append(.profile(name: "D"))
                }
            }
            .navigationTitle("탐색")
            .navigationDestination(for: ExploreRoute.self) { route in
                switch route {
                case .profile(let name):
                    // 프로필화면
                    ProfileView(name: name)
                }
            }
        }
        // 탐색 Path 값이 변했을때
        .onChange(of: router.explorePath) { oldValue, newValue in
            print("현재 ExplorePath = \(newValue)")
        }
    }
}

/// 프로필 화면
struct ProfileView: View {
    /// 이름
    let name: String
    
    var body: some View {
        Text("\(name)의 프로필")
            .font(.title)
    }
}

//#Preview {
//    ExploreTabView()
//}
