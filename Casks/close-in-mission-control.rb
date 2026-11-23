cask "close-in-mission-control" do
  version "0.1.8"
  sha256 "4e7a5fa25d58801d7c4c62f563bd285dc2ed5d25365920865da2a1757d07fdd6"

  url "https://github.com/leyiwu/close-in-mission-control/releases/download/v#{version}/Close-in-Mission-Control-#{version}.zip"
  name "Close in Mission Control"
  desc "Adds a close button to window thumbnails in Mission Control"
  homepage "https://github.com/leyiwu/close-in-mission-control"

  depends_on macos: :sonoma

  app "Close in Mission Control.app"

  zap trash: [
    "~/Library/Logs/CloseInMissionControl",
    "~/Library/Preferences/org.closeinmissioncontrol.app.plist",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple, so macOS blocks its first launch.
    Open it once, then allow it in System Settings → Privacy & Security → Open Anyway,
    or run:
      xattr -dr com.apple.quarantine "#{appdir}/Close in Mission Control.app"

    It then asks for Accessibility access, which it needs to work.
  EOS
end
