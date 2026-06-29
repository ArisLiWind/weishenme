import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NotificationsView()
                .tabItem {
                    Label("通知", systemImage: "bell")
                }

            QuestionView()
                .tabItem {
                    Label("提问", systemImage: "questionmark.circle.fill")
                }

            UserView()
                .tabItem {
                    Label("用户", systemImage: "person")
                }
        }
        .tint(.white)
    }
}

private struct NotificationsView: View {
    private let notices = [
        Notice(title: "新的思考模板", body: "“如果呢”支持 A/B 结果对比和编辑。", color: .yellow),
        Notice(title: "今日问题", body: "试着问一个能被验证的问题。", color: .cyan),
        Notice(title: "分析完成", body: "原因线程会保存在你的答案书。", color: .green)
    ]

    var body: some View {
        NavigationStack {
            List(notices) { notice in
                HStack(alignment: .top, spacing: 12) {
                    Circle()
                        .fill(notice.color)
                        .frame(width: 10, height: 10)
                        .padding(.top, 6)

                    VStack(alignment: .leading, spacing: 6) {
                        Text(notice.title)
                            .font(.headline)
                        Text(notice.body)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 8)
            }
            .listStyle(.insetGrouped)
            .navigationTitle("通知")
        }
    }
}

private struct UserView: View {
    private let metrics = [
        UserMetric(title: "本周提问", value: "18"),
        UserMetric(title: "已保存分析", value: "42"),
        UserMetric(title: "连续思考", value: "7 天")
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 14) {
                        Text("为")
                            .font(.title.bold())
                            .foregroundStyle(.black)
                            .frame(width: 58, height: 58)
                            .background(.yellow, in: Circle())

                        VStack(alignment: .leading, spacing: 4) {
                            Text("你的答案书")
                                .font(.title3.bold())
                            Text("把问题整理成可行动的答案")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }

                Section("数据") {
                    ForEach(metrics) { metric in
                        HStack {
                            Text(metric.title)
                            Spacer()
                            Text(metric.value)
                                .fontWeight(.bold)
                        }
                    }
                }

                Section("最近主题") {
                    FlowTags(tags: ["学习", "职业", "关系", "选择"])
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("用户")
        }
    }
}

private struct FlowTags: View {
    let tags: [String]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 74), spacing: 8)], alignment: .leading, spacing: 8) {
            ForEach(tags, id: \.self) { tag in
                Text(tag)
                    .font(.footnote.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color(.secondarySystemFill), in: Capsule())
            }
        }
        .padding(.vertical, 4)
    }
}
