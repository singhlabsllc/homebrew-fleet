cask "fleet-next" do
  version "0.32.10"
  sha256 "268266198321b6df0ed680504b36f65423cc4ec21edc7c8d3087b5e797f291eb"

  url "https://github.com/singhlabsllc/homebrew-fleet/releases/download/fleet-next-v#{version}/Fleet-Next-#{version}-macos-arm64.tar.gz"
  name "Fleet Next"
  desc "Folder-native work board and tmux harness for AI coding agents"
  homepage "https://github.com/singhlabsllc/homebrew-fleet"

  depends_on formula: "tmux"
  depends_on macos: :monterey

  # The app goes into the user's own Applications folder: a Mac whose /Applications is not writable (a managed
  # one) made Homebrew run `sudo cp`, which fails outside a terminal. No admin rights are needed here, and the
  # app's updater looks in ~/Applications first. `--appdir` is ignored on purpose.
  app "Fleet.app", target: "#{Dir.home}/Applications/Fleet Next.app"
  binary "#{Dir.home}/Applications/Fleet Next.app/Contents/MacOS/fleet-next-desktop", target: "fleet-next"

  # The app is ad-hoc signed, so the download's quarantine flag is cleared while it is still staged, before it moves
  # (declarative steps run sandboxed: `~` there is a scratch home, but the staged folder is writable).
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Fleet.app"],
        chdir:          ".",
        must_succeed:   false,
        writable_paths: ["Fleet.app"]
  end

  zap trash: [
    "~/Library/Application Support/fleet-next",
    "~/Library/Preferences/dev.fleet-next.desktop.plist",
  ]
end
