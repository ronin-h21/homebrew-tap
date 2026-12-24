cask "pulsebar" do
  version "2.6.1"
  sha256 "cfadd3c3bae18a5a81c74074c662f6b59a74f0651c320bc07ac371d627782c74"

  url "https://github.com/ronin-h21/PulseBar/releases/download/v#{version}/PulseBar-#{version}-arm64.zip"
  name "PulseBar"
  desc "Ultra-lightweight (~15MB) native macOS Liquid Glass menu bar monitor, switches, battery limiter & icon manager"
  homepage "https://github.com/ronin-h21/PulseBar"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "PulseBar.app"

  uninstall quit: "com.pulsebar.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/PulseBar.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.pulsebar.app.plist",
    "~/Library/Caches/com.pulsebar.app",
  ]
end
