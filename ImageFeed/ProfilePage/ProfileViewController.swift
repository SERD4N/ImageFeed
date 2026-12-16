import UIKit

final class ProfileViewController: UIViewController {
    private var nameLabel: UILabel?

    override var preferredStatusBarStyle: UIStatusBarStyle {
        .lightContent
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "YPBlack")

        let avatarImageView = addAvatar()
        addProfileDetails(below: avatarImageView)
        addLogoutButton(alignedWith: avatarImageView)
    }

    private func addAvatar() -> UIImageView {
        let photo = UIImage(named: "Avatar")
        let imageView = UIImageView(image: photo ?? UIImage(systemName: "person.crop.circle.fill"))
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFit
        imageView.layer.cornerRadius = 35
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(imageView)

        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 32),
            imageView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 16),
            imageView.widthAnchor.constraint(equalToConstant: 70),
            imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor)
        ])

        return imageView
    }

    private func addProfileDetails(below avatarImageView: UIImageView) {
        let nameLabel = UILabel()
        nameLabel.text = "Екатерина Новикова"
        nameLabel.font = .systemFont(ofSize: 23, weight: .semibold)
        nameLabel.textColor = UIColor(named: "YPWhite")
        nameLabel.numberOfLines = 0
        self.nameLabel = nameLabel

        let loginLabel = UILabel()
        loginLabel.text = "@ekaterina_nov"
        loginLabel.font = .systemFont(ofSize: 13)
        loginLabel.textColor = UIColor(named: "YPGrey")

        let descriptionLabel = UILabel()
        descriptionLabel.text = "Hello, world!"
        descriptionLabel.font = .systemFont(ofSize: 13)
        descriptionLabel.textColor = UIColor(named: "YPWhite")
        descriptionLabel.numberOfLines = 0

        let details = UIStackView(arrangedSubviews: [nameLabel, loginLabel, descriptionLabel])
        details.axis = .vertical
        details.spacing = 8
        details.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(details)

        NSLayoutConstraint.activate([
            details.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 8),
            details.leadingAnchor.constraint(equalTo: avatarImageView.leadingAnchor),
            details.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        ])
    }

    private func addLogoutButton(alignedWith avatarImageView: UIImageView) {
        let icon = UIImage(named: "LogoutButton")?.withRenderingMode(.alwaysOriginal)
            ?? UIImage(systemName: "ipad.and.arrow.forward")
            ?? UIImage(systemName: "arrow.right")
            ?? UIImage()

        let button = UIButton.systemButton(
            with: icon,
            target: self,
            action: #selector(didTapLogoutButton)
        )
        button.tintColor = .red
        button.accessibilityLabel = "Убрать имя"
        button.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(button)

        NSLayoutConstraint.activate([
            button.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor),
            button.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            button.widthAnchor.constraint(equalToConstant: 44),
            button.heightAnchor.constraint(equalTo: button.widthAnchor)
        ])
    }

    @objc private func didTapLogoutButton() {
        nameLabel?.removeFromSuperview()
        nameLabel = nil
    }
}
