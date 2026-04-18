import SwiftUI

struct ContentView: View {
    @StateObject var vm = ContentViewModel()
    var body: some View {
        ZStack {
            Color(hex: "0A0A0E")
                .ignoresSafeArea()
            VStack(alignment: .leading) {
                VStack(alignment: .leading, spacing: 9) {
                    Text("СЕГОДНЯ")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(.gray)
                        .kerning(3)
                    Text(Date.now.dateToString())
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
                Spacer()
                    .frame().frame(maxHeight: 100)
                VStack(spacing: 10) {
                    Text(vm.text)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .multilineTextAlignment(.leading)
                        .padding(40)
                        .lineSpacing(6)
                        .background(Color(hex: "151523"))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    if vm.isLoading {
                        ProgressView()
                    }
                }
                Spacer()
                Button {
                    Task {
                        await vm.generate()
                    }
                } label: {
                    Text("Узнать факт дня")
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(20)
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .background(
                            LinearGradient(colors: [Color(hex: "7753F3"), Color(hex: "AD57CE"),], startPoint: .leading, endPoint: .trailing)
                            )
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    ContentView()
}
