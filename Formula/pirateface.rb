# Homebrew formula template. The release workflow fills the @@...@@ tokens from the published
# release's SHA256SUMS and pushes the result to whit3rabbit/homebrew-tap as Formula/pirateface.rb.
# Install: brew install whit3rabbit/tap/pirateface
class Pirateface < Formula
  desc "Unofficial Rust port of the Pirate Face CLI: Hugging Face models over BitTorrent"
  homepage "https://github.com/whit3rabbit/pirateface-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "673b08846b8ff49268691cf0748d6668a1e043427c767ca7ed0f195278863215"
    end
    on_intel do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "a54a3f6676f7552a228f3cbe5a1fe73c3f60ea73a79f6cd3434dac219e2144c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "245b163d12bf70f89a8a79785136b5dfac8a2b422064b7a52c511242431d377f"
    end
    on_intel do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f3470e6b21d516013f796c33e69024b8fd060630ec1d1bc57e0763bcfcf3b9e"
    end
  end

  def install
    bin.install "pf", "pirateface"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pf --version")
  end
end
