cask "nuzky" do
  version "0.1.18-alpha"
  sha256 "69c1267d1c9f5607190139b4ea0bb8779f2b62b1c32a01aae1628ab72e79b5ef"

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

  zap trash: [
    "~/Library/Caches/app.nuzky",
    "~/Library/Caches/nuzky",
    "~/Library/WebKit/app.nuzky",
  ]
end
