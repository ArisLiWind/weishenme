import SwiftUI

struct QuestionView: View {
    @State private var mode: QuestionMode = .why
    @State private var questionText = ""
    @State private var lastQuestion = ""
    @State private var isFlipped = false

    private var fullQuestion: String {
        "\(mode.prefix)\(questionText.trimmingCharacters(in: .whitespacesAndNewlines))\(mode.suffix)"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    composer
                    flipCard
                }
                .padding(20)
                .padding(.bottom, 18)
            }
            .background(AppBackground())
            .navigationTitle("为什么")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isFlipped = false
                        questionText = ""
                        lastQuestion = ""
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .accessibilityLabel("清空")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Answer Book")
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)
                .textCase(.uppercase)

            Text("为什么")
                .font(.system(size: 58, weight: .black, design: .default))
                .minimumScaleFactor(0.65)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var composer: some View {
        VStack(alignment: .leading, spacing: 16) {
            Picker("问题类型", selection: $mode) {
                ForEach(QuestionMode.allCases) { item in
                    Text(item.title).tag(item)
                }
            }
            .pickerStyle(.segmented)
            .onChange(of: mode) {
                isFlipped = false
            }

            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text(mode.prefix)
                    .font(.largeTitle.bold())
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)

                TextField("在这里填写", text: $questionText, axis: .vertical)
                    .font(.title3.weight(.semibold))
                    .textFieldStyle(.plain)
                    .lineLimit(1...3)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .background(.thinMaterial, in: Capsule())
                    .submitLabel(.done)
                    .onSubmit(analyze)

                Text(mode.suffix)
                    .font(.largeTitle.bold())
            }

            Button(action: analyze) {
                Label("确认分析", systemImage: "sparkles")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(questionText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
    }

    private var flipCard: some View {
        ZStack {
            QuestionCardFront(mode: mode)
                .opacity(isFlipped ? 0 : 1)
                .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))

            AnalysisBack(mode: mode, question: lastQuestion)
                .opacity(isFlipped ? 1 : 0)
                .rotation3DEffect(.degrees(isFlipped ? 0 : -180), axis: (x: 0, y: 1, z: 0))
        }
        .animation(.spring(response: 0.55, dampingFraction: 0.82), value: isFlipped)
        .frame(minHeight: 390)
        .accessibilityElement(children: .contain)
    }

    private func analyze() {
        let trimmed = questionText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        lastQuestion = "\(mode.prefix)\(trimmed)\(mode.suffix)"
        isFlipped = true
    }
}

private struct QuestionCardFront: View {
    let mode: QuestionMode

    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: mode.systemImage)
                .font(.system(size: 54, weight: .bold))
                .foregroundStyle(.white.opacity(0.94))

            Text("?")
                .font(.system(size: 136, weight: .black))
                .foregroundStyle(.white)

            Text(frontHint)
                .font(.headline)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.78))
                .padding(.horizontal)
        }
        .frame(maxWidth: .infinity, minHeight: 390)
        .background(
            LinearGradient(
                colors: [.cyan, Color(red: 0.27, green: 0.39, blue: 0.55), Color(red: 0.16, green: 0.02, blue: 0.22)],
                startPoint: .top,
                endPoint: .bottom
            ),
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(.white.opacity(0.18))
        }
    }

    private var frontHint: String {
        switch mode {
        case .why: "看见原因如何互相连接。"
        case .whatIf: "把两条可能路径放在一起比较。"
        case .how: "拆出真正决定成败的要素。"
        }
    }
}

private struct AnalysisBack: View {
    let mode: QuestionMode
    let question: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(sectionLabel)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)

                    Text(question)
                        .font(.title3.bold())
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()

                Text(mode.badge)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.black)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(.cyan, in: Capsule())
            }

            switch mode {
            case .why:
                CauseThread()
            case .whatIf:
                ScenarioCompare()
            case .how:
                FactorBreakdown()
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: 390, alignment: .topLeading)
        .background(Color(.secondarySystemBackground).opacity(0.86), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(.white.opacity(0.14))
        }
    }

    private var sectionLabel: String {
        switch mode {
        case .why: "Cause Thread"
        case .whatIf: "Scenario Compare"
        case .how: "Action Anatomy"
        }
    }
}

private struct CauseThread: View {
    private let nodes = [
        ("表层现象", "先把问题当成系统结果，而不是个人缺陷。"),
        ("原因 01", "即时奖励不足，启动反馈太远。"),
        ("原因 02", "路径没有切小，行动成本被放大。"),
        ("验证方法", "改变一个变量，观察启动率是否提高。")
    ]

    var body: some View {
        VStack(spacing: 10) {
            ForEach(nodes, id: \.0) { node in
                HStack(alignment: .top, spacing: 12) {
                    Circle()
                        .fill(.cyan)
                        .frame(width: 10, height: 10)
                        .padding(.top, 6)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(node.0)
                            .font(.subheadline.weight(.bold))
                        Text(node.1)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding(12)
                .background(Color(.tertiarySystemFill), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }
}

private struct ScenarioCompare: View {
    @State private var optionA = "继续保持现状：短期最省力，但信息不会增加，风险会在截止时间附近集中。"
    @State private var optionB = "尝试新路径：更早得到真实反馈，成本更早暴露，选择余地更大。"

    var body: some View {
        VStack(spacing: 12) {
            EditableScenario(title: "A 方案", text: $optionA)
            EditableScenario(title: "B 方案", text: $optionB)
        }
    }
}

private struct EditableScenario: View {
    let title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.bold())
            TextEditor(text: $text)
                .font(.footnote)
                .scrollContentBackground(.hidden)
                .frame(minHeight: 82)
                .padding(8)
                .background(Color(.tertiarySystemFill), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}

private struct FactorBreakdown: View {
    private let factors = [
        ("1", "定义完成标准", "把“做好”改写成可判断的交付物。"),
        ("2", "找最小闭环", "选择一天内能完成的版本，让问题尽快进入现实。"),
        ("3", "安排反馈点", "在执行前决定检查时间，避免只凭感觉判断进展。")
    ]

    var body: some View {
        VStack(spacing: 10) {
            ForEach(factors, id: \.0) { factor in
                HStack(alignment: .top, spacing: 12) {
                    Text(factor.0)
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(width: 34, height: 34)
                        .background(.yellow, in: Circle())

                    VStack(alignment: .leading, spacing: 4) {
                        Text(factor.1)
                            .font(.subheadline.bold())
                        Text(factor.2)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding(12)
                .background(Color(.tertiarySystemFill), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }
}

private struct AppBackground: View {
    var body: some View {
        LinearGradient(
            colors: [
                Color(red: 0.05, green: 0.06, blue: 0.06),
                Color(red: 0.11, green: 0.12, blue: 0.12),
                Color(red: 0.06, green: 0.06, blue: 0.07)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}
