cask "starkindler" do
  version "1.10.1"
  sha256 "3645157a6ee25b968815369dbe3ed1443d2ab225ad25b632e3cbedd3811f0c4f"

  url "https://github.com/emkey1/starkindler/releases/download/v#{version}/Starkindler-#{version}.dmg"
  name "Starkindler"
  desc "Voxel exploration and strategy game about relighting a dying galaxy"
  homepage "https://github.com/emkey1/starkindler"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Starkindler.app"

  # Quit a running game before upgrading or removing it, so the next launch is the new version.
  uninstall quit: "io.github.emkey1.Starkindler"

  # The journeys are in the first of these.
  zap trash: [
    "~/Library/Application Support/Starkindler",
    "~/Library/Caches/io.github.emkey1.Starkindler",
    "~/Library/HTTPStorages/io.github.emkey1.Starkindler",
    "~/Library/Preferences/io.github.emkey1.Starkindler.plist",
    "~/Library/Saved Application State/io.github.emkey1.Starkindler.savedState",
  ]
end
