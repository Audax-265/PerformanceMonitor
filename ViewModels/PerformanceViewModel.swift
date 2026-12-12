import Foundation
import Combine

final class PerformanceViewModel: ObservableObject {

    @Published var items: [PerformanceItem] = []

    init() {
        loadItems()
    }

    func loadItems() {
        items = (1...1000).map { number in
            PerformanceItem(
                title: "Elemento \(number)",
                description: "Información de prueba número \(number)",
                number: number
            )
        }
    }

    func addItem() {
        let nextNumber = items.count + 1

        let newItem = PerformanceItem(
            title: "Elemento \(nextNumber)",
            description: "Nuevo elemento agregado",
            number: nextNumber
        )

        items.append(newItem)
    }
}
