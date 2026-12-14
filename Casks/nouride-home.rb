cask "nouride-home" do
  version "0.2.4"
  sha256 "4ecd6fb88fab70e3402adb13afeef4eadde3942a579dafda6595ced69581390c"

  url "https://github.com/nouverse/nouride-home/releases/download/v#{version}/nouride-home-#{version}.dmg"
  name "Nouride Home"
  desc "Run Nouride on this computer and open its dashboard"
  homepage "https://github.com/nouverse/nouride-home"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Nouride Home.app"

  # The app is signed ad-hoc, not notarized: with the quarantine attribute Homebrew's download gives it, macOS refuses
  # to open it. Homebrew has no switch for this any more (`--no-quarantine` was removed in 6.0.14).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Nouride Home.app"]
  end

  zap launchctl: [
        "tech.nouverse.nouride.home.login",
        "tech.nouverse.nouride.home.nouride",
      ],
      trash:     [
        "~/Library/Application Support/tech.nouverse.nouride.home",
        "~/Library/Caches/tech.nouverse.nouride.home",
        "~/Library/HTTPStorages/tech.nouverse.nouride.home.binarycookies",
        "~/Library/LaunchAgents/tech.nouverse.nouride.home.login.plist",
        "~/Library/Preferences/tech.nouverse.nouride.home.plist",
        "~/Library/WebKit/tech.nouverse.nouride.home",
      ]
end
