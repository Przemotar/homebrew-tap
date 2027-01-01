# For a tap of our own (Przemotar/homebrew-tap): Homebrew's main list takes only notarised apps.
cask "hubdeck" do
  version "1.1.2"
  sha256 "927d84015d1cc108eb0d6c26e0c5db74e1399467b6eafdfc4e4d426667b43a8e"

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
