import UIKit

final class SingleImageViewController: UIViewController {
    var image: UIImage? {
        didSet {
            guard isViewLoaded else { return }
            imageView.image = image
            lastViewportSize = .zero
            view.setNeedsLayout()
        }
    }

    private var lastViewportSize: CGSize = .zero

    @IBOutlet var imageView: UIImageView!
    @IBOutlet weak var scrollView: UIScrollView!
    
    @IBAction private func didTapBackButton() {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction private func didTapShareButton(_ sender: UIButton) {
        guard let image else { return }

        let activityController = UIActivityViewController(activityItems: [image], applicationActivities: nil)
        activityController.popoverPresentationController?.sourceView = sender
        activityController.popoverPresentationController?.sourceRect = sender.bounds
        present(activityController, animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        scrollView.contentInsetAdjustmentBehavior = .never
        imageView.image = image
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let viewportSize = scrollView.bounds.size
        guard viewportSize != lastViewportSize,
              viewportSize.width > 0, viewportSize.height > 0,
              let image, image.size.width > 0, image.size.height > 0 else { return }

        lastViewportSize = viewportSize
        let fillScale = max(viewportSize.width / image.size.width, viewportSize.height / image.size.height)

        scrollView.minimumZoomScale = min(1, fillScale)
        scrollView.maximumZoomScale = max(1.25, fillScale * 2)
        scrollView.setZoomScale(1, animated: false)
        imageView.frame = CGRect(origin: .zero, size: image.size)
        scrollView.contentSize = image.size

        scrollView.setZoomScale(fillScale, animated: false)
        scrollView.minimumZoomScale = fillScale

        let contentSize = scrollView.contentSize
        scrollView.contentOffset = CGPoint(
            x: max(0, (contentSize.width - viewportSize.width) / 2),
            y: max(0, (contentSize.height - viewportSize.height) / 2)
        )
    }
}

extension SingleImageViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        imageView
    }
}
