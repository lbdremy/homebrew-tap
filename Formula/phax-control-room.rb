class PhaxControlRoom < Formula
  desc "Window on a phax project, beside your coding agent"
  homepage "https://www.phax.run"
  url "https://github.com/lbdremy/homebrew-tap/releases/download/phax-control-room-0.1.0-pre.3/phax-control-room-0.1.0-pre.3-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.3"
  sha256 "6252cb4c3273a26f2c12048530393a588569c9af7d369bdebb7c5777ceea7afe"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "phax-control-room"
    doc.install "README.md", "LICENSE.txt", "THIRD-PARTY-NOTICES.txt"
  end

  def caveats
    <<~EOS
      It runs the phax on your PATH. If you do not have it:
        npm install -g @lbdremy/phax
    EOS
  end

  test do
    system bin/"phax-control-room", "--version"
  end
end
