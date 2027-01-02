class Tuckle < Formula
  desc "Live activities in your Mac's notch for commands, scripts and coding agents"
  homepage "https://github.com/Muhammad-AnasKhan/tuckle"
  url "https://github.com/Muhammad-AnasKhan/tuckle/releases/download/v0.4.1/tuckle-0.4.1.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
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
