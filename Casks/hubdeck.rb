# For a tap of our own (Przemotar/homebrew-tap): Homebrew's main list takes only notarised apps.
cask "hubdeck" do
  version "1.1.0"
  sha256 "f89787e64f6d2038c7c249319b9f4fd674af953951414722459fb93ce45ee268"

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
