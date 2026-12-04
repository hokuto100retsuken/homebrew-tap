class Flock < Formula
  desc "Run Claude Code and Antigravity CLI agents side by side in one terminal"
  homepage "https://github.com/hokuto100retsuken/flock"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hokuto100retsuken/flock/releases/download/v0.2.2/flock-aarch64-apple-darwin.tar.gz"
      sha256 "3699ffb5f022edb5a36944674b678724e58e30939dc1eb684165933933a9c629"
    end
    on_intel do
      url "https://github.com/hokuto100retsuken/flock/releases/download/v0.2.2/flock-x86_64-apple-darwin.tar.gz"
      sha256 "9569cbc30f8ed3251cd2936a8515beea119a0d3758f1bbe2e5581d23357d4ce4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hokuto100retsuken/flock/releases/download/v0.2.2/flock-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35be88c0412c7e077e3e4bef54d8e9f8d9f9b36d22d1f2084820eb556bedee60"
    end
  end

  def install
    bin.install "flock"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/flock help 2>&1", 1)
  end
end
