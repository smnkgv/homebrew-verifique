class Verifique < Formula
  desc "Verification queue for coding agents"
  homepage "https://verifique.ai"
  version "0.3.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.8/verifique-macos-arm64.tar.gz"
      sha256 "0bedb1a2efc0ce07ffe06b97f22c9dbe3dbc9823986e9ca739e3f6e620484251"
    end
    on_intel do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.8/verifique-macos-x64.tar.gz"
      sha256 "9bc1f562d6dcd1f252dc7c085614b56dbb0019f2298b4ca5b81f6bf94dbf2c75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.8/verifique-linux-arm64.tar.gz"
      sha256 "593457bc2c69ea4807c85b12684214a313909dc1581ab57380c59afdd7f2c6b9"
    end
    on_intel do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.8/verifique-linux-x64.tar.gz"
      sha256 "3c5726baf6a85e26582abc1eced616fa5bf77dd0fc6ffcdd557048f280210e7d"
    end
  end

  def install
    bin.install "verifique"
  end

  def caveats
    <<~EOS
      Database support is an add-on. Install the ones your projects use, such as:
        verifique plugin add postgres mongo redis
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verifique --version")
  end
end
