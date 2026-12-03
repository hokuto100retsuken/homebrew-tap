class Flock < Formula
  desc "Run Claude Code and Antigravity CLI agents side by side in one terminal"
  homepage "https://github.com/hokuto100retsuken/flock"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hokuto100retsuken/flock/releases/download/v0.2.1/flock-aarch64-apple-darwin.tar.gz"
      sha256 "6926731dcd0dfdf0797f5a54b3595f2263ef117e23e5cdcc85b9ad154eba04b1"
    end
    on_intel do
      url "https://github.com/hokuto100retsuken/flock/releases/download/v0.2.1/flock-x86_64-apple-darwin.tar.gz"
      sha256 "4510644be54a58c680b3a88fffc499179513a64b714523f02b874684c4d932be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hokuto100retsuken/flock/releases/download/v0.2.1/flock-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "adf38ee1f08cfc20cbc296f2def80b03a083218eecc4462bcb51d79fe98dad2a"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/flock help 2>&1", 1)
  end
end
