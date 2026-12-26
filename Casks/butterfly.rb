cask "butterfly" do
  version "1.31.11"
  sha256 "cdbc3d5f7b9d1d405ae991233772095ee918596602172ed9f07fe73d0b7a3d64"

  url "https://github.com/butterflyformac/releases/releases/download/v#{version}/Butterfly-#{version}.zip"
  name "Butterfly for Mac"
  desc "Scrolling tiling window manager"
  homepage "https://butterflyformac.com/"

  livecheck do
    url "https://updates.butterflyformac.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Butterfly.app"

  zap trash: [
    "~/Library/Application Support/Butterfly",
    "~/Library/Logs/Butterfly",
    "~/Library/Preferences/com.butterflyformac.butterfly.plist",
  ]
end
