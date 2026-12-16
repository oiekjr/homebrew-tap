class FwdDeck < Formula
  desc "Manage SSH local port forwarding profiles"
  homepage "https://github.com/oiekjr/fwd-deck"
  if Hardware::CPU.arm?
    url "https://github.com/oiekjr/fwd-deck/releases/download/v26.1217.1/fwd-deck_26.1217.1_aarch64-apple-darwin.tar.gz"
    sha256 "5773df8b88667df5f305a87ff9e19a455544108519457a589fdb39b051837475"
  else
    url "https://github.com/oiekjr/fwd-deck/releases/download/v26.1217.1/fwd-deck_26.1217.1_x86_64-apple-darwin.tar.gz"
    sha256 "d92879e2f797926da7ab755ad9c21a2b21c03386066da94b930faf18456b9c42"
  end
  license "MIT"

  depends_on :macos

  def install
    bin.install "fwd-deck"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/fwd-deck --help")
  end
end
