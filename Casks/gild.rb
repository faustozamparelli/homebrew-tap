cask "gild" do
  version "0.1.0"
  sha256 "82979701eeb71ac8f0f30fab0f04616922ce55e037f4a2e8a00107f8bc44618d"

  url "https://github.com/faustozamparelli/gild/releases/download/v#{version}/Gild-#{version}-macos-arm64.zip"
  name "Gild"
  desc "Screen and camera recorder with layouts, auto-zoom and captions"
  homepage "https://github.com/faustozamparelli/gild"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Gild.app"

  # Recordings in ~/Library/Application Support/Gild are left alone on purpose.
  zap trash: "~/Library/Preferences/com.faustozamparelli.gild.plist"

  caveats <<~EOS
    Gild is not notarized yet. If macOS blocks the first launch,
    open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
