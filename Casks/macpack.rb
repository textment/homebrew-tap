cask "macpack" do
  version "1.3.0"
  sha256 "887ef8ade30e2289d235e837fc0ed67c3a1dab9be8f840784e842392f70269bf"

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
