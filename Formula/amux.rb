class Amux < Formula
  desc "Restore Amp tmux workspaces from a simple TSV config"
  homepage "https://github.com/zainfathoni/amux"
  version "0.7.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.12/amux-v0.7.12-darwin-arm64.tar.gz"
      sha256 "69c6a8844f19ef5f0a6fb3f343e97a01ea4e316e93e5fc80700ff8a8271b1c1b"
    else
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.12/amux-v0.7.12-darwin-amd64.tar.gz"
      sha256 "5dec250540e2f24fb9eae129b8fa9b24b881c25a72158fe3830a3aca01f41e1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.12/amux-v0.7.12-linux-arm64.tar.gz"
      sha256 "0bc6d8ccfaec956fd3b86eccc5d98205cd0a8358fd39a307c017c17dfe7a41eb"
    else
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.12/amux-v0.7.12-linux-amd64.tar.gz"
      sha256 "decaae089ad793418a5c24b11fd3f4fc8dbb437e22c9768a4204b12805a834ab"
    end
  end

  depends_on "tmux"

  def install
    bin.install "amux"
  end

  test do
    assert_match "amux v#{version}", shell_output("#{bin}/amux version")
  end
end
