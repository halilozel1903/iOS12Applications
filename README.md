# Bull's Eye

[![CI](https://github.com/halilozel1903/iOS12Applications/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/iOS12Applications/actions/workflows/ci.yml)

A small slider game for iPhone and iPad, written in Swift with UIKit. The app picks a number from 1 to 100 and you put the slider as close to it as you can, without seeing the value of the slider.

The repository started as an iOS 12 exercise. The app now uses the current iOS SDK.

| Move the slider | Result |
| :---: | :---: |
| <img src="docs/screenshots/game.png" width="220" alt="Move the slider"> | <img src="docs/screenshots/result.png" width="220" alt="Result"> |

## Scoring

| Distance to the target | Points |
| --- | --- |
| 0 | 200 |
| 1 | 149 |
| More | 100 minus the distance |

The rules are in [`Game.swift`](BullsEyeApp/Game.swift), and the user interface is built in code in [`ViewController.swift`](BullsEyeApp/ViewController.swift) with stack views and Auto Layout.

## Build

Open `BullsEyeApp.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.
