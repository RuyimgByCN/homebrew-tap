cask "mytermx" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "12010fab82203361c0d7afee4d10f9a17a0ca2b288e215b906bfbb3daa02d817",
         intel: "3f5a72b92e657ca6271718c973b5358d77134d0b475a2d8b4f24143d747043c7"

  url "https://github.com/RuyimgByCN/MyTermX-Releases/releases/download/v#{version}/MyTermX_#{version}_#{arch}.dmg"
  name "MyTermX"
  desc "Cross-platform SSH / SFTP terminal client"
  homepage "https://github.com/RuyimgByCN/MyTermX-Releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "MyTermX.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MyTermX.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.mytermx.client",
    "~/Library/Caches/com.mytermx.client",
    "~/Library/Preferences/com.mytermx.client.plist",
    "~/Library/Saved Application State/com.mytermx.client.savedState",
  ]
end
