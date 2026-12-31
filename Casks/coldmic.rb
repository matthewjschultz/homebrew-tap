cask "coldmic" do
  version "1.3"
  sha256 "5a30dc62336e210f7828f6ca1041c4fff543df2e89028b6293512351c99047bd"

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
