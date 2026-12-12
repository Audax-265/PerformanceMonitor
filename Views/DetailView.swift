import SwiftUI

struct DetailView: View {

    let item: PerformanceItem

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "chart.bar.fill")
                .font(.system(size: 55))
                .foregroundStyle(.blue)

            Text(item.title)
                .font(.largeTitle)
                .bold()

            Text(item.description)
                .font(.body)

            Text("Número: \(item.number)")
                .foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
    }
}
