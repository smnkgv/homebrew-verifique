cask "verifique-panel" do
  version "0.3.9"

  on_arm do
    sha256 "2c06e2a420115f11c249883bfe6d76b900b73e2db891d0b4127493d9a2591db4"
    url "https://github.com/smnkgv/verifique/releases/download/v#{version}/verifique-panel-macos-arm64.dmg"
  end
  on_intel do
    sha256 "74e5c8beaf3f41efe5ba07b34f3f2175bb0fa342f42a65d26bb5dbf87427b888"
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
