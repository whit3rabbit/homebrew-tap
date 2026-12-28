# Made from packaging/homebrew/bundsh.rb in whit3rabbit/oh-my-bundsh. Change it there.
cask "bundsh" do
  arch arm: "arm64", intel: "x64"

  version "0.0.6"
  sha256 arm:   "e31259d571066bddfc4c9716119c7dcd93619ea2a711b688a26af4203fbd88d8",
         intel: "17d228cb7b4ef9608079c2940966e00fb0872317288269081bf3f1545a8252d0"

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
