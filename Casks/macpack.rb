cask "macpack" do
  version "1.2.0"
  sha256 "6d2db50aaef33f2c4efe94410fc869fe1d8aee879755bf9ce816ea765b26d1c5"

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
