cask "starkindler" do
  version "1.11.0"
  sha256 "0adeeb50cc75f9af48ad60ac47ebcaba8ef99dd3df6fc24fe1aebf7cbd9a3d04"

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
