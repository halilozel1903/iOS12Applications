import XCTest

final class BullsEyeTests: AppTestCase {
    func testScoresAGuessAndStartsOver() throws {
        waitFor(app.staticTexts["Round: 1"])
        try screenshot("game")

        // The slider starts at 50, so the score follows from the target.
        let target = try XCTUnwrap(Int(app.staticTexts["target"].label))
        let difference = abs(target - 50)
        let points = 100 - difference + (difference == 0 ? 100 : difference == 1 ? 50 : 0)

        app.buttons["Hit me!"].tap()
        waitFor(app.staticTexts["You hit 50, the target was \(target).\nYou scored \(points) points."])
        sleep(1)
        try screenshot("result")
        app.buttons["Next round"].tap()
        waitFor(app.staticTexts["Round: 2"])
        XCTAssertTrue(app.staticTexts["Score: \(points)"].exists)

        app.buttons["Start over"].tap()
        waitFor(app.staticTexts["Round: 1"])
        XCTAssertTrue(app.staticTexts["Score: 0"].exists)
    }
}
