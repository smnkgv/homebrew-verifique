class Verifique < Formula
  desc "Verification queue for coding agents"
  homepage "https://verifique.ai"
  version "0.3.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.9/verifique-macos-arm64.tar.gz"
      sha256 "ea097cc7ae2ae974e35961ab1650ef867c48495d7fe52d9b6596f3da8192adf2"
    end
    on_intel do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.9/verifique-macos-x64.tar.gz"
      sha256 "e072566f67b7111503b79142a5cc44ed5a7a6b02520d7524eaa90c33bb1cc0bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.9/verifique-linux-arm64.tar.gz"
      sha256 "5592a357e215bc3212461df8f10579b954cdf978e9d1c9b99250c91f26e6c4d7"
    end
    on_intel do
      url "https://github.com/smnkgv/verifique/releases/download/v0.3.9/verifique-linux-x64.tar.gz"
      sha256 "e589147428a34135fd5195520d46ccebe8c01ab21cf2f40aa3629b92add4709e"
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
