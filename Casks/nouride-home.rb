cask "nouride-home" do
  version "0.2.3"
  sha256 "33d5c040d72fc548598c09e0a33eeecb6e7a3e1560eee8e9c39df12441445778"

  url "https://github.com/nouverse/nouride-home/releases/download/v#{version}/nouride-home-#{version}.dmg"
  name "Nouride Home"
  desc "Run Nouride on this computer and open its dashboard"
  homepage "https://github.com/nouverse/nouride-home"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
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
