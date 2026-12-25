cask "nuzky" do
  version "0.1.22-alpha"
  sha256 "12541bbdb09e9dc206ce0f7f39e1cf1a02b20e86cef6ad355c0691ed422d8b1a"

  url "https://github.com/nuzkyapp/nuzky/releases/download/v#{version}/Nuzky_#{version}_aarch64.dmg",
      verified: "github.com/nuzkyapp/nuzky/"
  name "Nuzky"
  desc "Video editor with transcript cutting, local captions and AI agents"
  homepage "https://nuzky.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Nuzky.app"
  binary "#{appdir}/Nuzky.app/Contents/Resources/bin/nuzky"

  zap trash: [
    "~/Library/Caches/app.nuzky",
    "~/Library/Caches/nuzky",
    "~/Library/WebKit/app.nuzky",
  ]
end
