# Homebrew formula template. The release workflow fills the @@...@@ tokens from the published
# release's SHA256SUMS and pushes the result to whit3rabbit/homebrew-tap as Formula/pirateface.rb.
# Install: brew install whit3rabbit/tap/pirateface
class Pirateface < Formula
  desc "Unofficial Rust port of the Pirate Face CLI: Hugging Face models over BitTorrent"
  homepage "https://github.com/whit3rabbit/pirateface-rs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "5fe447643b86faecb04d7d1ed5beb848865afd0c0f8cc7ca5e37128f87bb63d1"
    end
    on_intel do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "317f12d500c7958fe8b015276210b76dda19e01aa989cb6f81ba9672881557b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e87c6badd10182a4bd4ad2a92bfa5c980a123d218295d9aad6d22b2da1fb4ff"
    end
    on_intel do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3722926855d71e83d2ab0183bff109e76a10781810e682c0276ab1ae55275c5"
    end
  end

  def install
    bin.install "pf", "pirateface"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pf --version")
  end
end
