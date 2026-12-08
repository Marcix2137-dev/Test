import SwiftUI

struct ContentView: View {
    @AppStorage("licznik") private var count = 0

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.04, blue: 0.05).ignoresSafeArea()

            VStack(spacing: 24) {
                Text("LICZNIK")
                    .font(.caption.weight(.bold))
                    .tracking(2)
                    .foregroundColor(.gray)

                Text("\(count)")
                    .font(.system(size: 72, weight: .bold))
                    .foregroundColor(.white)

                Button {
                    count += 1
                } label: {
                    Text("+1")
                        .font(.title2.weight(.bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.white)
                        .cornerRadius(12)
                }

                Button {
                    count = 0
                } label: {
                    Text("Reset")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(12)
                }
            }
            .padding(28)
        }
    }
}
