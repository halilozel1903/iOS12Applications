import UIKit

class ViewController: UIViewController {
    private var game = Game()

    private let targetLabel = UILabel()
    private let scoreLabel = UILabel()
    private let roundLabel = UILabel()
    private let slider = UISlider()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Bull's Eye"
        view.backgroundColor = .systemBackground
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Start over",
            primaryAction: UIAction { [weak self] _ in self?.startOver() }
        )
        layOutViews()
        updateUI()
    }

    // MARK: - Actions

    private func hitMe() {
        let value = Int(slider.value.rounded())
        let target = game.target
        let result = game.guess(value)
        updateLabels()

        let alert = UIAlertController(
            title: title(for: result),
            message: "You hit \(value), the target was \(target).\nYou scored \(result.points) points.",
            preferredStyle: .alert
        )
        // The next round starts when the player has read the result.
        alert.addAction(UIAlertAction(title: "Next round", style: .default) { [weak self] _ in
            self?.game.startNextRound()
            self?.updateUI()
        })
        present(alert, animated: true)
    }

    private func startOver() {
        game = Game()
        updateUI()
    }

    private func title(for result: Game.Result) -> String {
        switch result.difference {
        case 0: "Perfect!"
        case 1...5: "You almost had it!"
        case 6...10: "Pretty good!"
        default: "Not even close"
        }
    }

    // MARK: - Views

    private func updateUI() {
        slider.setValue(50, animated: true)
        updateLabels()
    }

    private func updateLabels() {
        targetLabel.text = "\(game.target)"
        scoreLabel.text = "Score: \(game.score)"
        roundLabel.text = "Round: \(game.round)"
    }

    private func layOutViews() {
        let instruction = UILabel()
        instruction.text = "Put the bull's eye as close as you can to"
        instruction.font = .preferredFont(forTextStyle: .headline)
        instruction.textAlignment = .center
        instruction.numberOfLines = 0

        targetLabel.font = .monospacedDigitSystemFont(ofSize: 72, weight: .bold)
        targetLabel.textAlignment = .center
        targetLabel.accessibilityIdentifier = "target"

        slider.minimumValue = 1
        slider.maximumValue = 100
        slider.accessibilityLabel = "Guess"
        let sliderRow = UIStackView(arrangedSubviews: [edgeLabel("1"), slider, edgeLabel("100")])
        sliderRow.spacing = 12

        var configuration = UIButton.Configuration.borderedProminent()
        configuration.title = "Hit me!"
        configuration.buttonSize = .large
        let hitButton = UIButton(
            configuration: configuration,
            primaryAction: UIAction { [weak self] _ in self?.hitMe() }
        )

        for label in [scoreLabel, roundLabel] { label.font = .preferredFont(forTextStyle: .title3) }
        let scores = UIStackView(arrangedSubviews: [scoreLabel, roundLabel])
        scores.distribution = .equalSpacing

        let stack = UIStackView(arrangedSubviews: [instruction, targetLabel, sliderRow, hitButton, scores])
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        let guide = view.safeAreaLayoutGuide
        let width = stack.widthAnchor.constraint(equalTo: guide.widthAnchor, constant: -48)
        width.priority = .defaultHigh
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: guide.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: guide.centerYAnchor),
            stack.widthAnchor.constraint(lessThanOrEqualToConstant: 560),
            width,
        ])
    }

    private func edgeLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .body)
        label.setContentHuggingPriority(.required, for: .horizontal)
        return label
    }
}
