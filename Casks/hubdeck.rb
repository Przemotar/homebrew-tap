# Written by the HubDeck repository at each release.
cask "hubdeck" do
  version "0.2.9"
  sha256 "d8164f62a513ff9c2c3db4bda8e09f29a9ff2e8be16a0df1451ee73aa64fb897"

  url "https://github.com/Przemotar/hubdeck/releases/download/v#{version}/HubDeck_#{version}_universal.dmg"
  name "HubDeck"
  desc "Open software for the MasterHUB modular controller"
  homepage "https://przemotar.github.io/hubdeck/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "HubDeck.app"

  zap trash: [
    "~/Library/Application Support/dev.hubdeck.app",
    "~/Library/Caches/dev.hubdeck.app",
    "~/Library/WebKit/dev.hubdeck.app",
  ]

  caveats <<~EOS
    HubDeck is not notarised by Apple. At the first start macOS says it cannot check the app:
    open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
