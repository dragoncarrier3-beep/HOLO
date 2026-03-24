import SwiftUI

struct AmbientBackground: View {
    var acknowledged: Bool

    @State private var drift1 = false
    @State private var drift2 = false
    @State private var drift3 = false

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.035, blue: 0.055)

            orb(color: Color(red: 0.09, green: 0.09, blue: 0.14),
                diameter: 500, blurRadius: 130, opacity: 0.3,
                offset: drift1 ? CGSize(width: 25, height: -35) : CGSize(width: -25, height: 35))

            orb(color: Color(red: 0.07, green: 0.08, blue: 0.12),
                diameter: 420, blurRadius: 110, opacity: 0.25,
                offset: drift2 ? CGSize(width: -40, height: 25) : CGSize(width: 40, height: -25))

            orb(color: Color(red: 0.06, green: 0.06, blue: 0.10),
                diameter: 380, blurRadius: 100, opacity: 0.2,
                offset: drift3 ? CGSize(width: 30, height: 45) : CGSize(width: -30, height: -45))

            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 0.15, green: 0.10, blue: 0.07), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: 300
                    )
                )
                .frame(width: 600, height: 600)
                .blur(radius: 80)
                .opacity(acknowledged ? 0.15 : 0)
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 10).repeatForever(autoreverses: true)) {
                drift1 = true
            }
            withAnimation(.easeInOut(duration: 14).repeatForever(autoreverses: true)) {
                drift2 = true
            }
            withAnimation(.easeInOut(duration: 11).repeatForever(autoreverses: true)) {
                drift3 = true
            }
        }
    }

    private func orb(color: Color, diameter: CGFloat, blurRadius: CGFloat, opacity: Double, offset: CGSize) -> some View {
        Circle()
            .fill(color)
            .frame(width: diameter, height: diameter)
            .blur(radius: blurRadius)
            .opacity(opacity)
            .offset(offset)
    }
}

#Preview {
    AmbientBackground(acknowledged: false)
}
