import Foundation

struct Turning: Identifiable, Codable, Equatable {
    let id: UUID
    var dateCreated: Date
    var title: String
    var blankSize: String
    var species: String
    var finish: String
    var notes: String

    init(id: UUID = UUID(), dateCreated: Date = Date(), title: String = "", blankSize: String = "", species: String = "", finish: String = "", notes: String = "") {
        self.id = id
        self.dateCreated = dateCreated
        self.title = title
        self.blankSize = blankSize
        self.species = species
        self.finish = finish
        self.notes = notes
    }
}
