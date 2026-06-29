import Foundation
import SwiftUI

enum QuestionMode: String, CaseIterable, Identifiable {
    case why
    case whatIf
    case how

    var id: String { rawValue }

    var title: String {
        switch self {
        case .why: "为什么"
        case .whatIf: "如果呢"
        case .how: "怎么做"
        }
    }

    var prefix: String {
        switch self {
        case .why: "为什么"
        case .whatIf: "如果"
        case .how: "怎么做"
        }
    }

    var suffix: String {
        switch self {
        case .why: "？"
        case .whatIf: "呢？"
        case .how: "？"
        }
    }

    var badge: String {
        switch self {
        case .why: "原因线程"
        case .whatIf: "左右对比"
        case .how: "关键要素"
        }
    }

    var systemImage: String {
        switch self {
        case .why: "point.3.connected.trianglepath.dotted"
        case .whatIf: "rectangle.split.2x1"
        case .how: "checklist"
        }
    }
}

struct Notice: Identifiable {
    let id = UUID()
    let title: String
    let body: String
    let color: Color
}

struct UserMetric: Identifiable {
    let id = UUID()
    let title: String
    let value: String
}
