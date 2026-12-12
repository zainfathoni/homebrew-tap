class Amux < Formula
  desc "Restore Amp tmux workspaces from a simple TSV config"
  homepage "https://github.com/zainfathoni/amux"
  version "0.7.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.13/amux-v0.7.13-darwin-arm64.tar.gz"
      sha256 "bf6b2b80b3cee19efa9fa52f1e9630793dfbeb792bbdd441f6a5168c8c3cf7fa"
    else
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.13/amux-v0.7.13-darwin-amd64.tar.gz"
      sha256 "ca4d911d16534fdb456b412557b45e31a12bfd73091abec121b653dff25e6997"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.13/amux-v0.7.13-linux-arm64.tar.gz"
      sha256 "3cc3ef7852b420cbb992c42f327249101f09d919ede7b914d0b09167187eff33"
    else
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.13/amux-v0.7.13-linux-amd64.tar.gz"
      sha256 "008e69ab89daacb79d8b5c1e03c0d7b21ccd1ad85cd67d40b04ee63457a180c3"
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
