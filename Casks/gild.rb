cask "gild" do
  version "0.1.2"
  sha256 "1d28e2a1ea52d66e6c118fb841160abd2a5befe0fd37c2695091169fc3f4accc"

  url "https://github.com/faustozamparelli/gild/releases/download/v#{version}/Gild-#{version}-macos-arm64.zip"
  name "Gild"
  desc "Screen and camera recorder with layouts, auto-zoom and captions"
  homepage "https://github.com/faustozamparelli/gild"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Gild.app"

  # Gild is not notarized yet: without this, every install and upgrade
  # opens with macOS's "Move to Trash / Done" warning.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Gild.app"]
  end

  # Recordings in ~/Library/Application Support/Gild are left alone on purpose.
  zap trash: "~/Library/Preferences/com.faustozamparelli.gild.plist"
end
