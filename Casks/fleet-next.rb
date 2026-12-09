cask "fleet-next" do
  version "0.21.0"
  sha256 "212fc33e541d156b73c4287dc0c2d7261d78e0af5ddcc59577d5815228e9d278"

  url "https://github.com/singhlabsllc/homebrew-fleet/releases/download/fleet-next-v#{version}/Fleet-Next-#{version}-macos-arm64.tar.gz"
  name "Fleet Next"
  desc "Folder-native work board and tmux harness for AI coding agents"
  homepage "https://github.com/singhlabsllc/homebrew-fleet"

  depends_on macos: :monterey
  depends_on formula: "tmux"

  # The app goes into the user's own Applications folder: a Mac whose /Applications is not writable (a managed
  # one) made Homebrew run `sudo cp`, which fails outside a terminal. No admin rights are needed here, and the
  # app's updater looks in ~/Applications first. `--appdir` is ignored on purpose.
  app "Fleet.app", target: "#{Dir.home}/Applications/Fleet Next.app"
  binary "#{Dir.home}/Applications/Fleet Next.app/Contents/MacOS/fleet-next-desktop", target: "fleet-next"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{Dir.home}/Applications/Fleet Next.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/fleet-next",
    "~/Library/Preferences/dev.fleet-next.desktop.plist",
  ]
end
