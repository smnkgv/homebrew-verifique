cask "verifique-panel" do
  version "0.3.8"

  on_arm do
    sha256 "2fc005602f3a7baf3376e7d14c9a1410c32c9451a42ddf793e28a332f4f9a27e"
    url "https://github.com/smnkgv/verifique/releases/download/v#{version}/verifique-panel-macos-arm64.dmg"
  end
  on_intel do
    sha256 "d7356f6a32dfad5814fe9eea7580075cbb1fd32c6139a9733eea01242062a2e4"
    url "https://github.com/smnkgv/verifique/releases/download/v#{version}/verifique-panel-macos-x64.dmg"
  end

  name "verifique"
  desc "Status-bar panel for the verifique verification queue"
  homepage "https://verifique.ai"

  depends_on formula: "smnkgv/verifique/verifique"

  app "verifique.app"

  caveats <<~EOS
    The panel acts through the verifique command, which this cask installs as well.
    To open the panel at every login, use `verifique panel install` instead, which also
    sets that up.
  EOS
end
