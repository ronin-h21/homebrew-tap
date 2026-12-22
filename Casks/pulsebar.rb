cask "pulsebar" do
  version "2.2.3"
  sha256 "aa290c00d4739754f6b4b10f706a489f6ff9d3e21dddff00158116dba1a6b44d"

  url "https://github.com/ronin-h21/PulseBar/releases/download/v#{version}/PulseBar-#{version}-arm64.zip"
  name "PulseBar"
  desc "Ultra-lightweight (~15MB) native macOS Liquid Glass menu bar monitor, switches, battery limiter & icon manager"
  homepage "https://github.com/ronin-h21/PulseBar"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PulseBar.app"

  uninstall quit: "com.pulsebar.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/PulseBar.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.pulsebar.app.plist",
    "~/Library/Caches/com.pulsebar.app",
  ]
end
