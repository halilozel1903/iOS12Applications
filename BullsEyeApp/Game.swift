/// The rules of Bull's Eye, without any user interface.
struct Game {
    struct Result: Equatable {
        let difference: Int
        let points: Int
    }

    private(set) var target = Int.random(in: 1...100)
    private(set) var score = 0
    private(set) var round = 1

    /// 100 points minus the distance to the target, with a bonus of 100 for a
    /// perfect hit and 50 for being off by one.
    mutating func guess(_ value: Int) -> Result {
        let difference = abs(target - value)
        let bonus = [0: 100, 1: 50][difference] ?? 0
        let result = Result(difference: difference, points: 100 - difference + bonus)
        score += result.points
        return result
    }

    mutating func startNextRound() {
        round += 1
        target = .random(in: 1...100)
    }
}
