class Tuckle < Formula
  desc "Live activities in your Mac's notch for commands, scripts and coding agents"
  homepage "https://github.com/Muhammad-AnasKhan/tuckle"
  url "https://github.com/Muhammad-AnasKhan/tuckle/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "e942a56a27fad9a901a705060b7341d93cfff25abc28224aa193b60d8ebd552e"
  license "MIT"

  depends_on xcode: ["15.3", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/tuckle", ".build/release/tuckle-media"
    system "codesign", "--force", "--sign", "-", "--identifier", "dev.tuckle", bin/"tuckle"
    # macOS only shares now-playing data with identifiers that start with com.apple.
    system "codesign", "--force", "--sign", "-", "--identifier", "com.apple.tuckle.media", bin/"tuckle-media"
  end

  def caveats
    <<~EOS
      Start Tuckle, now and whenever you log in:
        tuckle login on
      Connect Claude Code and Codex:
        tuckle setup
      Show long terminal commands by themselves, by adding this to ~/.zshrc:
        eval "$(tuckle shell)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuckle --version")
  end
end
