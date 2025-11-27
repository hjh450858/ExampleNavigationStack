//
//  HomeTabView.swift
//  ExampleNavigationStack
//
//  Created by 황재현 on 11/27/25.
//

import SwiftUI


/// 홈 탭뷰
struct HomeTabView: View {
    // 공유 객체
    @EnvironmentObject var router: AppRouter
    
    
    var body: some View {
        NavigationStack(path: $router.homePath) {
            VStack {
                ScrollView(.horizontal) {
                    Text("Home Stack: " + router.homeDebugDescription)
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(8)
                        .background(Color.yellow.opacity(0.2))
                        .cornerRadius(8)
                }
                .padding(.vertical, 8)
                
                List {
                    Button("1번 상세로 이동") {
                        router.homePath.append(.detail(id: 1))
                    }
                    Button("2번 상세로 이동") {
                        router.homePath.append(.detail(id: 2))
                    }
                    Button("3번 상세로 이동") {
                        router.homePath.append(.detail(id: 3))
                    }
                }
            }
            .navigationTitle("홈")
            .navigationDestination(for: HomeRoute.self) { route in
                switch route {
                case .detail(let id):
                    HomeDetailView(id: id)
                }
            }
        }
        // 홈 Path 값이 변했을때
        .onChange(of: router.homePath) { oldValue, newValue in
            print("현재 HomePath = \(newValue)")
        }
    }
}

/// 홈 상세 화면
struct HomeDetailView: View {
    /// 아이디
    let id: Int
    
    var body: some View {
        Text("홈 상세 화면 - ID = \(id)")
            .font(.largeTitle)
    }
}

//#Preview {
//    HomeTabView()
//}
