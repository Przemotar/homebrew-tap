# Written at each release of Mizar.
cask "mizar" do
  version "0.2.2"
  sha256 "7fe6d0b44c5b384a5878b282d3bbdf2589e137819321e2aa55dd5f77a90dc971"

  url "https://github.com/Przemotar/mizar/releases/download/v#{version}/Mizar_#{version}_universal.dmg"
  name "Mizar"
  desc "Runs several Claude Code sessions side by side"
  homepage "https://ptarkowski.com/mizar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mizar.app"

  zap trash: [
    "~/.claude-launcher",
    "~/Library/Application Support/com.ptarkowski.mizar",
    "~/Library/Caches/com.ptarkowski.mizar",
    "~/Library/Logs/com.ptarkowski.mizar",
    "~/Library/WebKit/com.ptarkowski.mizar",
  ]

  caveats <<~EOS
    Mizar is not notarised by Apple. At the first start macOS says it cannot check the app:
    open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
