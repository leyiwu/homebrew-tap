cask "key-editor" do
  version "0.2.1"
  sha256 "85f7edb24358e167ce8ac8aa7c02f962256ee4e0f61438722ff353bae9d43dc2"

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
