import Foundation

/// One completed task run, saved on the device.
struct HistoryItem: Identifiable, Codable, Equatable {
    let id: UUID
    let task: String
    let result: String
    let timestamp: Date

    init(task: String, result: String, timestamp: Date = Date()) {
        self.id = UUID()
        self.task = task
        self.result = result
        self.timestamp = timestamp
    }
}
