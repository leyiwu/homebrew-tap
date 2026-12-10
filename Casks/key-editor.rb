cask "key-editor" do
  version "0.1.0"
  sha256 "18140d3519fae80d46386529b934dec11cdfc5e0bd39f69b3f724d34165cba09"

  url "https://github.com/leyiwu/key-editor/releases/download/v#{version}/Key-Editor-#{version}.zip"
  name "Key Editor"
  desc "Switches between Chinese and English when Shift is tapped on its own"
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
