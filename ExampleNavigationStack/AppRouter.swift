//
//  AppRouter.swift
//  ExampleNavigationStack
//
//  Created by 황재현 on 11/27/25.
//

import Foundation
import SwiftUI

/// 홈 루트
enum HomeRoute: Hashable {
    case detail(id: Int)
}

///탐색 루트
enum ExploreRoute: Hashable {
    case profile(name: String)
}

/// 앱 루트
final class AppRouter: ObservableObject {
    /// 홈 Path
    @Published var homePath: [HomeRoute] = []
    /// 탐색 Path
    @Published var explorePath: [ExploreRoute] = []
}

extension AppRouter {
    /// 홈 루트 디버그용
    var homeDebugDescription: String {
        homePath.map { "\($0)" }.joined(separator: " -> ")
    }
    
    /// 탐색 루트 디버그용
    var exploreDebugDescription: String {
        explorePath.map { "\($0)" }.joined(separator: " -> ")
    }
}
