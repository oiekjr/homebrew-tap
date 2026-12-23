class FwdDeck < Formula
  desc "Manage SSH local port forwarding profiles"
  homepage "https://github.com/oiekjr/fwd-deck"
  if Hardware::CPU.arm?
    url "https://github.com/oiekjr/fwd-deck/releases/download/v26.1223.1/fwd-deck_26.1223.1_aarch64-apple-darwin.tar.gz"
    sha256 "97ae691224db4414f33555baf73140bf68f98684396b39e81f5825fc1790547f"
  else
    url "https://github.com/oiekjr/fwd-deck/releases/download/v26.1223.1/fwd-deck_26.1223.1_x86_64-apple-darwin.tar.gz"
    sha256 "582fc34bf3c0e584eec6f9a6b91f5e271ea9a6c9e80d62b5aee981e1a94425b0"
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
