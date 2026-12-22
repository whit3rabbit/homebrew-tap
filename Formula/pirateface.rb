# Homebrew formula template. The release workflow fills the @@...@@ tokens from the published
# release's SHA256SUMS and pushes the result to whit3rabbit/homebrew-tap as Formula/pirateface.rb.
# Install: brew install whit3rabbit/tap/pirateface
class Pirateface < Formula
  desc "Unofficial Rust port of the Pirate Face CLI: Hugging Face models over BitTorrent"
  homepage "https://github.com/whit3rabbit/pirateface-rs"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "228bf8264eac56ffda64f094094cfb258820dff49fbe7daa4450264ce4a1f107"
    end
    on_intel do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0a6f46efce52ea2cdae2cfc4c2b88dbe2bbb523dde3d68298714bddacf4d35df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "80f901d43e0347aa75179237451ca480dc996462976ff0b397f769a7271996c8"
    end
    on_intel do
      url "https://github.com/whit3rabbit/pirateface-rs/releases/download/v#{version}/pirateface-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "052d9866a3f775d28ca19ab3b80925f20b8fd59794c956946ad81448a3864113"
    end
  end

  def install
    bin.install "pf", "pirateface"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pf --version")
  end
end
