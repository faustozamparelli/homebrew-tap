cask "gild" do
  version "0.1.5"
  sha256 "47827936606c670d6e639025b7c2e4ea05beeca4de229d0cfbe2e7afbce8c23a"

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
