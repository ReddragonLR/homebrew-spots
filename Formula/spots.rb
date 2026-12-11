class Spots < Formula
  desc "Self-hosted task tracker for you and your coding agents"
  homepage "https://reddragonlr.github.io/spots/"
  version "0.2.0"
  license "MIT"

  # On Linux, use install.sh: there `spots service install` would record the Cellar path, which upgrades delete.
  depends_on :macos

  on_arm do
    url "https://github.com/ReddragonLR/spots/releases/download/v0.2.0/spots-aarch64-apple-darwin.tar.gz"
    sha256 "10f3c9a26423bd0c4afcc1075ad6b7c29db554154d65e7611ffbcef830468527"
  end

  on_intel do
    url "https://github.com/ReddragonLR/spots/releases/download/v0.2.0/spots-x86_64-apple-darwin.tar.gz"
    sha256 "4ba052f6dec25e74a0e8c5f3d5fe483e4f61e03d44f8ea70bd9f07e26c2f3554"
  end

  def install
    bin.install "spots"
  end

  def caveats
    <<~EOS
      Run Spots in the background, now and at every login, then open the board:
        spots service install
        spots open
      After `brew upgrade spots`, run `spots service install` again to restart it on the new version.
    EOS
  end

  test do
    assert_match "spots #{version}", shell_output("#{bin}/spots --version")
  end
end
