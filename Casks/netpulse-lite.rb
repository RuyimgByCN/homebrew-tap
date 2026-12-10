cask "netpulse-lite" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.1"
  sha256 arm:   "617a382003ec5fcf22e7cd4d6a60a91aa566ce03e18876f539cc23af91881743",
         intel: "6cc8665e010ebd673a68f6a7af91d169e37a7b37fb97fa21db7872e8b89cea78"

  url "https://github.com/RuyimgByCN/NetPulse/releases/download/v#{version}/NetPulseLite-v#{version}-#{arch}.dmg"
  name "NetPulse Lite"
  desc "Minimal native macOS menu bar network speed monitor"
  homepage "https://github.com/RuyimgByCN/NetPulse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "NetPulse Lite.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/NetPulse Lite.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.netpulse.lite.plist",
  ]
end
