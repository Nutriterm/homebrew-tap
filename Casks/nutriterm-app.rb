cask "nutriterm-app" do
  version "1.0.1"
  sha256 "ff4a65dafe64c5e0ded9ae3cc8c0263ef57fc1a72802fde0d3771f784093158d"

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
