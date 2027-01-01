# Made from packaging/homebrew/bundsh.rb in whit3rabbit/oh-my-bundsh. Change it there.
cask "bundsh" do
  arch arm: "arm64", intel: "x64"

  version "0.0.8"
  sha256 arm:   "64a7f07dea5836514f28f940b85b157ec2a76627f391c2d184a622bf73ae0fc7",
         intel: "384e3ce936a40102930aee966abf620a3c82e2954a708e73ca8459f626bdb2eb"

  url "https://github.com/whit3rabbit/oh-my-bundsh/releases/download/v#{version}/bundsh-#{version}-macos-#{arch}.zip"
  name "Oh My BunDSH"
  desc "Private-by-default coding agent in a desktop window or the browser"
  homepage "https://github.com/whit3rabbit/oh-my-bundsh"

  depends_on macos: :ventura

  app "Oh My BunDSH.app"
  # Everything is inside the app, so one xattr command covers the engine too.
  binary "#{appdir}/Oh My BunDSH.app/Contents/Resources/bin/bundsh"

  uninstall quit: "io.github.whit3rabbit.bundsh"

  # Not ~/.bundsh, which holds sessions, settings and API keys. `bundsh uninstall --purge` deletes that.
  zap trash: [
    "~/Library/Caches/io.github.whit3rabbit.bundsh",
    "~/Library/HTTPStorages/io.github.whit3rabbit.bundsh",
    "~/Library/WebKit/io.github.whit3rabbit.bundsh",
  ]

  caveats <<~EOS
    The app is not signed by a registered developer, so macOS blocks it and the
    bundsh command. Run this once after each install or upgrade:

      xattr -dr com.apple.quarantine "#{appdir}/Oh My BunDSH.app"
  EOS
end
