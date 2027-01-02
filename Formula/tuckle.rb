class Tuckle < Formula
  desc "Live activities in your Mac's notch for commands, scripts and coding agents"
  homepage "https://github.com/Muhammad-AnasKhan/tuckle"
  url "https://github.com/Muhammad-AnasKhan/tuckle/releases/download/v0.4.1/tuckle-0.4.1.tar.gz"
  sha256 "bf1d078e06a6f233cf1e5cb86b8b028d868bdb1d2e5d2298b6e148a564ad5fca"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "tuckle", "tuckle-media"
  end

  def caveats
    <<~EOS
      Start Tuckle and connect your coding agents and terminal:
        tuckle setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuckle --version")
  end
end
