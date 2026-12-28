cask "coldmic" do
  version "1.0"
  sha256 "1a72bf296762d40dc5a6cd48698530dc0d55f837898141f669f0bb520a008c1a"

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
