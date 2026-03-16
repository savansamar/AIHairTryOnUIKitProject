
import UIKit

class HairCardCell: UICollectionViewCell {

    private let nameLabel = UILabel()
    private let priceLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)

        layer.cornerRadius = 16
        backgroundColor = .white

        nameLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        priceLabel.font = .systemFont(ofSize: 12)

        let stack = UIStackView(arrangedSubviews: [nameLabel, priceLabel])
        stack.axis = .vertical
        stack.spacing = 4
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    func configure(model: HairstyleModel) {
        nameLabel.text = model.name
        priceLabel.text = "$\(model.price)"
    }
}
