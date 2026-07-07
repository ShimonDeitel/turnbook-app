import Foundation
import Combine

@MainActor
final class Store: ObservableObject {
    @Published var items: [Turning] = []
    @Published var isPro: Bool = false

    static let freeLimit = 12

    private let fileURL: URL = {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir.appendingPathComponent("turnbook_items.json")
    }()

    init() {
        load()
        if items.isEmpty {
            items = [
            Turning(title: "Piece title 1", blankSize: "Blank size (in) 1", species: "Wood species 1", finish: "Finish applied 1", notes: "Notes 1"),
            Turning(title: "Piece title 2", blankSize: "Blank size (in) 2", species: "Wood species 2", finish: "Finish applied 2", notes: "Notes 2"),
            Turning(title: "Piece title 3", blankSize: "Blank size (in) 3", species: "Wood species 3", finish: "Finish applied 3", notes: "Notes 3")
            ]
            save()
        }
    }

    var canAddMore: Bool {
        isPro || items.count < Store.freeLimit
    }

    func add(_ item: Turning) {
        items.insert(item, at: 0)
        save()
    }

    func update(_ item: Turning) {
        guard let idx = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[idx] = item
        save()
    }

    func delete(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        save()
    }

    func delete(_ item: Turning) {
        items.removeAll { $0.id == item.id }
        save()
    }

    func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return }
        if let decoded = try? JSONDecoder().decode([Turning].self, from: data) {
            items = decoded
        }
    }

    func save() {
        guard let data = try? JSONEncoder().encode(items) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }
}
