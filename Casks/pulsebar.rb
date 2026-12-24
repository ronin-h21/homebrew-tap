cask "pulsebar" do
  version "2.6.0"
  sha256 "155a0d685488644a4bb497fa5a4f23110e80a20bd80a18199575f7ac6de42561"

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
