cask "inlet" do
  version "0.1.8"
  sha256 "c38023dc0f469ce098a0262d2743b029404abcb7326a320ce3b1bdb761347929"

  url "https://github.com/colbytimm/inlet-releases/releases/download/v#{version}/Inlet-#{version}.zip"
  name "Inlet"
  desc "Arc-style web browser built on WebKit"
  homepage "https://github.com/colbytimm/inlet-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Inlet.app"

  zap trash: [
    "~/Library/Application Scripts/com.colbytimm.inletbrowser",
    "~/Library/Application Support/Inlet Browser",
    "~/Library/Caches/com.colbytimm.inletbrowser",
    "~/Library/Containers/com.colbytimm.inletbrowser",
    "~/Library/HTTPStorages/com.colbytimm.inletbrowser",
    "~/Library/HTTPStorages/com.colbytimm.inletbrowser.binarycookies",
    "~/Library/Preferences/com.colbytimm.inletbrowser.plist",
    "~/Library/Saved Application State/com.colbytimm.inletbrowser.savedState",
    "~/Library/WebKit/com.colbytimm.inletbrowser",
  ]
end
