cask "blurt" do
  version "0.3"
  sha256 "5c5617634467ec2d8493eed1a08232d16a71ed43e7f7e22fcdba3aa80b3d78b8"

  url "https://github.com/lightware-dev/blurt/releases/download/v#{version}/Blurt-#{version}-macOS.zip",
      verified: "github.com/lightware-dev/blurt/"
  name "Blurt"
  desc "Menu-bar dictation client that types your speech into the focused field"
  homepage "https://blurtvoice.com/"

  # The GitHub release exposes a versioned asset per tag; livecheck reads the
  # latest v* release so `brew bump-cask-pr` / `brew livecheck` see new versions.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura # matches LSMinimumSystemVersion 13.0

  app "Blurt.app"

  # Blurt is a menu-bar agent (LSUIElement); make sure it's not running on
  # upgrade/uninstall so the bundle can be replaced cleanly.
  uninstall quit: "com.blurtvoice.mac"

  zap trash: [
    "~/Library/Caches/com.blurtvoice.mac",
    "~/Library/Preferences/com.blurtvoice.mac.plist",
    "~/Library/Saved Application State/com.blurtvoice.mac.savedState",
  ]
end
