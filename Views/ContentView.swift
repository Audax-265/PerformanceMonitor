import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = PerformanceViewModel()

    var body: some View {
        NavigationStack {
            VStack {

                HStack {
                    VStack(alignment: .leading) {
                        Text("Elementos registrados")
                            .font(.headline)

                        Text("\(viewModel.items.count) elementos")
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Button {
                        viewModel.addItem()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                    }
                }
                .padding()

                ScrollView {
                    LazyVStack(spacing: 10) {
                        ForEach(viewModel.items) { item in
                            NavigationLink {
                                DetailView(item: item)
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(item.title)
                                            .font(.headline)

                                        Text(item.description)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(.secondary)
                                }
                                .padding()
                                .background(
                                    Color.gray.opacity(0.12)
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("PerformanceMonitor")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        InfoView()
                    } label: {
                        Image(systemName: "info.circle")
                    }
                }
            }
        }
    }
}

