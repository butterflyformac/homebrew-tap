cask "butterfly" do
  version "1.31.14"
  sha256 "4f179522b2d96e4837895bcb745b73f5b4d1de34871c5b13c7a8aa3b90c66728"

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
