cask "starkindler" do
  version "1.8.1"
  sha256 "f4d1e3160f499497ed83bd23154ddb6ca6807edfbe9801a8c52c4e1f3b5ce2f0"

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
