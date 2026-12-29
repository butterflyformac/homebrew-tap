cask "butterfly" do
  version "1.31.13"
  sha256 "82f09f0e41f990fa4a9c3c2abf19ff9c077a22e309bf3f0c17eda221b677614d"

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
