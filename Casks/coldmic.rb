cask "coldmic" do
  version "1.2"
  sha256 "16da6b360001aa2bac94b5dabe1a91e569dfdc0df95005ce076da2b96e7bbf25"

  url "https://coldmic.app/releases/ColdMic-#{version}.dmg"
  name "ColdMic"
  desc "Menu bar app that mutes your microphone with a system-wide shortcut"
  homepage "https://coldmic.app"

  auto_updates true
  depends_on macos: :sonoma

  app "ColdMic.app"

  zap trash: [
    "~/Library/Preferences/dev.mjs.app.coldmic.plist",
    "~/Library/Saved Application State/dev.mjs.app.coldmic.savedState",
    "~/Library/Application Support/ColdMic",
  ]
end
