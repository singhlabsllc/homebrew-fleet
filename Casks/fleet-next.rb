cask "fleet-next" do
  version "0.5.0"
  sha256 "ba4cb0d899ff7c2f22a5deff8df2a8ce82e21cbb84395e5ef3f3f3112520c0d0"

  url "https://github.com/singhlabsllc/homebrew-fleet/releases/download/fleet-next-v#{version}/Fleet-Next-#{version}-macos-arm64.tar.gz"
  name "Fleet Next"
  desc "Folder-native work board and tmux harness for AI coding agents"
  homepage "https://github.com/singhlabsllc/homebrew-fleet"

  depends_on macos: :monterey

  app "Fleet.app", target: "Fleet Next.app"
  binary "#{appdir}/Fleet Next.app/Contents/MacOS/fleet-next-desktop", target: "fleet-next"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Fleet Next.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/fleet-next",
    "~/Library/Preferences/dev.fleet-next.desktop.plist",
  ]
end
