cask "key-editor" do
  version "0.2.0"
  sha256 "dbd31be78085f0ec3533aa185386b55fdeafbcff34c6788118480cae964f585c"

  url "https://github.com/leyiwu/key-editor/releases/download/v#{version}/Key-Editor-#{version}.zip"
  name "Key Editor"
  desc "Switches between English and a second language when Shift is tapped on its own"
  homepage "https://github.com/leyiwu/key-editor"

  depends_on macos: :sonoma

  app "Key Editor.app"

  zap trash: [
    "~/Library/Logs/KeyEditor",
    "~/Library/Preferences/org.keyeditor.app.plist",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple, so macOS blocks its first launch.
    Open it once, then allow it in System Settings → Privacy & Security → Open Anyway,
    or run:
      xattr -dr com.apple.quarantine "#{appdir}/Key Editor.app"

    It then asks for Accessibility access, which it needs to work.
  EOS
end
