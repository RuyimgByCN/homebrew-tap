cask "mytermx" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "9f3f00012d7ba0de3e83206a8f0b9fa2fc357ea08049a88ffa31acb257eeb9a8",
         intel: "45c7071b12c562f040b6ddd1a5c737cdeea72ad225427277bf9f8fb21813d206"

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
