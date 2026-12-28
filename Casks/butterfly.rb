cask "butterfly" do
  version "1.31.12"
  sha256 "00c743188653c3d63fae9caa274e17f82a02f588b2a2c7dbe987188a8655720f"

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
