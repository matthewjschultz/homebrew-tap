cask "coldmic" do
  version "1.0"
  sha256 "5e83c3e118800597e1b7aa90816ce7c05cb246950643eefc68bb03bbacef3bbc"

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
