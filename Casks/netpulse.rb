cask "netpulse" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.1"
  sha256 arm:   "b590a3e3eda17b33e0621279ec028eecc2b2f044b863e8c7f669d6ffd519d9bd",
         intel: "f3eef9c541bb3ccdbac836984824f925ba7beaf55df61a2e03b231f2a0661bee"

  url "https://github.com/RuyimgByCN/NetPulse/releases/download/v#{version}/NetPulse-v#{version}-#{arch}.dmg"
  name "NetPulse"
  desc "Ultra-lightweight native macOS menu bar network speed & traffic monitor"
  homepage "https://github.com/RuyimgByCN/NetPulse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "NetPulse.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/NetPulse.app"]
  end

  zap trash: [
    "~/Library/Application Support/NetPulse",
    "~/Library/Preferences/com.netpulse.monitor.plist",
  ]
end
