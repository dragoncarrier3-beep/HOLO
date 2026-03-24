import SwiftUI

struct ContentView: View {
    @State private var inputText = ""
    @State private var showInput = false
    @State private var showResponse = false
    @State private var acknowledged = false
    @FocusState private var isInputFocused: Bool

    var body: some View {
        ZStack {
            AmbientBackground(acknowledged: acknowledged)

            GeometryReader { geometry in
                ZStack {
                    if showResponse {
                        Text("I hear you. I'm right here.")
                            .font(.system(size: 20, weight: .light))
                            .tracking(0.3)
                            .foregroundStyle(Color.white.opacity(0.85))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 48)
                            .position(
                                x: geometry.size.width / 2,
                                y: geometry.size.height * 0.42
                            )
                            .transition(.opacity)
                    }

                    if showInput {
                        VStack(spacing: 0) {
                            Spacer()

                            TextField("", text: $inputText, prompt:
                                Text("say anything")
                                    .foregroundStyle(Color.white.opacity(0.18))
                                    .font(.system(size: 16, weight: .light))
                            )
                            .font(.system(size: 16, weight: .light))
                            .tracking(0.2)
                            .foregroundStyle(Color.white.opacity(0.65))
                            .multilineTextAlignment(.center)
                            .textFieldStyle(.plain)
                            .focused($isInputFocused)
                            .submitLabel(.return)
                            .onSubmit(handleSubmit)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .padding(.horizontal, 48)

                            Rectangle()
                                .fill(Color.white.opacity(0.05))
                                .frame(height: 0.5)
                                .frame(maxWidth: 180)
                                .padding(.top, 12)

                            Spacer()
                                .frame(height: 60)
                        }
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .transition(.opacity)
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            Task { @MainActor in
                try? await Task.sleep(for: .milliseconds(300))
                withAnimation(.easeIn(duration: 0.6)) {
                    showInput = true
                }
            }
        }
    }

    private func handleSubmit() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        isInputFocused = false

        Task { @MainActor in
            withAnimation(.easeOut(duration: 0.5)) {
                showInput = false
            }

            try? await Task.sleep(for: .milliseconds(300))

            withAnimation(.easeInOut(duration: 1.0)) {
                acknowledged = true
            }

            try? await Task.sleep(for: .milliseconds(1200))

            withAnimation(.easeOut(duration: 1.4)) {
                showResponse = true
            }
        }
    }
}

#Preview {
    ContentView()
}
