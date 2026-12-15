class Amux < Formula
  desc "Restore Amp tmux workspaces from a simple TSV config"
  homepage "https://github.com/zainfathoni/amux"
  version "0.7.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.14/amux-v0.7.14-darwin-arm64.tar.gz"
      sha256 "07ca9f506e437694ff11496428e96e9ffb106c2949b84b66d96f37c1cdc384c3"
    else
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.14/amux-v0.7.14-darwin-amd64.tar.gz"
      sha256 "838dc11ee0226ed81d48ad912be65072298cce8a036c06906bcdf68ddc27b73d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.14/amux-v0.7.14-linux-arm64.tar.gz"
      sha256 "e56353c7ca9675121ad2302639305dc2a41777d826ff7c183608b42ec9be08db"
    else
      url "https://github.com/zainfathoni/amux/releases/download/v0.7.14/amux-v0.7.14-linux-amd64.tar.gz"
      sha256 "822bee50edd6ae758e62e891ceebe7d7badbb8928ea88632a71c7c7da9fdf48e"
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
