cask "nuzky" do
  version "0.1.21-alpha"
  sha256 "3304e742c7c7e30de5e682d4e283a69c2b53223976944c9a5713b51ce49e54dd"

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
