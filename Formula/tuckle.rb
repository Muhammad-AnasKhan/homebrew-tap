class Tuckle < Formula
  desc "Live activities in your Mac's notch for commands, scripts and coding agents"
  homepage "https://github.com/Muhammad-AnasKhan/tuckle"
  url "https://github.com/Muhammad-AnasKhan/tuckle/releases/download/v0.4.0/tuckle-0.4.0.tar.gz"
  sha256 "2f8abdb02857ff6df32c49c848acabac1f096231416e5f7b54f847c2890ea107"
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
