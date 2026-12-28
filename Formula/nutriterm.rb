class Nutriterm < Formula
  desc "Offline nutrition tracker for the terminal"
  homepage "https://nutriterm.com/"
  url "https://github.com/Nutriterm/nutriterm/releases/download/v1.0.0/nutriterm-1.0.0-source.tar.gz"
  sha256 "b651a1395e397a82095fa3ec753201387ffa460c2c388d094b335aac8aaf01b1"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nutriterm --version")
  end
end
