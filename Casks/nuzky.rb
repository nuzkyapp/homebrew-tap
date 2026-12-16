cask "nuzky" do
  version "0.1.19-alpha"
  sha256 "f9a0e0f42d12c45ce8630add105c6bccd4a8e9b38175201d38064b5a9db1d1d0"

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
