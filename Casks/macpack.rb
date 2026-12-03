cask "macpack" do
  version "1.1.0"
  sha256 "faeabfb9663efe5b950bb5e9414217e4f4b593000cd3264466d938c0315e0df3"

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
