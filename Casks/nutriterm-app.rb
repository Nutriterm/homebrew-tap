cask "nutriterm-app" do
  version "1.0.0"
  sha256 "38028f51f163847ab6ab37b616a23b0d282e00d7227a1be85c192cb38d7bf1b0"

  url "https://github.com/Nutriterm/nutriterm/releases/download/v#{version}/Nutriterm-#{version}-macOS-arm64.zip"
  name "Nutriterm"
  desc "Offline nutrition tracker"
  homepage "https://nutriterm.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Nutriterm.app"

  # Uninstalling leaves the diary in place.
end
