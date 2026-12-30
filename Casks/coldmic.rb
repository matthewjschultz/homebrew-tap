cask "coldmic" do
  version "1.1"
  sha256 "192a57e9ad7060c44c4637f75d6eb7f10bde0cbabb5951bd28dc646412f1f6cb"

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
