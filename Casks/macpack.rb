cask "macpack" do
  version "1.1.2"
  sha256 "be62cd0ef732761c47c615042f8c408798c8b2a0317d19bc5addcf875a15e00d"

  url "https://github.com/textment/macpack/releases/download/v#{version}/MacPack-#{version}.dmg"
  name "MacPack"
  desc "Back up and restore configuration files and dotfiles"
  homepage "https://macpack.textment.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "MacPack.app"

  zap trash: [
    "~/Library/Application Support/MacPack",
    "~/Library/Saved Application State/com.macpack.MacPack.savedState",
  ]
end
