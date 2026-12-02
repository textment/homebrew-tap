cask "macpack" do
  version "1.0.0"
  sha256 "16dba86fa41d6826d6680e124d82f28bed95ac91518b4147a97cec9f8bdee496"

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
