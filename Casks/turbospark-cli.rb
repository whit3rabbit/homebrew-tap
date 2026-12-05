cask "turbospark-cli" do
  version "0.14.0"
  sha256 "b492b08f4dc21ba6e413581a5b3fca1ce5f9c043e6534ffb316a2cd779fe91a0"

  url "https://github.com/whit3rabbit/turbospark/releases/download/v#{version}/turbospark-#{version}-macos-arm64.zip"
  name "turbospark command-line tools"
  desc "Apple Silicon MoE inference engine (command-line tools only, no desktop app)"
  homepage "https://github.com/whit3rabbit/turbospark"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  conflicts_with cask: "whit3rabbit/tap/turbospark"

  binary "turbospark"
  binary "turbospark-check"
  binary "turbospark-model"
  binary "turbospark-server"
  binary "turbospark-image"
  binary "turbospark-music"
  binary "turbospark-clone"
  binary "turbospark-speak"
  binary "turbospark-enhance"
  binary "turbospark-steer"
  binary "turbospark-ocr"
  binary "turbospark-acp-agent"
end
