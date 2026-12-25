cask "macbatteryguard" do
  version "0.3.0"
  sha256 "f8b49198a8798f9a449404b35d4e0ef4ab49d2d7a19af63a3f20d8380160012a"

  url "https://github.com/bunnyloop7/MacBatteryGuard/releases/download/v#{version}/MacBatteryGuard-#{version}-arm64.dmg"
  name "MacBatteryGuard"
  desc "Battery longevity and coding-agent sleep prevention menu bar app"
  homepage "https://github.com/bunnyloop7/MacBatteryGuard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MacBatteryGuard.app"

  uninstall quit: "com.bunnyloop7.MacBatteryGuard"

  zap trash: [
    "~/Library/Application Support/MacBatteryGuard",
    "~/Library/Preferences/com.bunnyloop7.MacBatteryGuard.plist",
  ]

  caveats <<~EOS
    MacBatteryGuard is currently ad-hoc signed (not notarized with an Apple Developer ID yet).
    If macOS Gatekeeper blocks first launch, clear the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/MacBatteryGuard.app

    If you installed the optional Root Helper, remove it before uninstalling the app
    via Settings -> Extended Control (Helper) -> Remove, or run:
      sudo bash /Applications/MacBatteryGuard.app/Contents/Resources/uninstall-helper.sh
  EOS
end
