cask "bifrost" do
  arch arm: "aarch64", intel: "amd64"

  version "2.1.4"
  sha256 arm:   "b9edc029e6f9c7f8a2ec4f9ca66bcf6067fa40f7db876da7e9ceb38705ad2bb2",
         intel: "8413708a68697806aeceb138c817c4906b6b444fcdf96d42f209c5dcda956591"

  url "https://github.com/zacharee/Bifrost/releases/download/#{version}/bifrost-#{version}-mac-#{arch}.zip"
  name "Bifrost"
  desc "Samsung Firmware Downloader"
  homepage "https://github.com/zacharee/Bifrost"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  app "Bifrost.app"

  uninstall quit: "Bifrost"

  zap trash: [
    "~/Library/Application Support/Bifrost",
    "~/Library/Preferences/tk.zwander.samsungfirmwaredownloader.plist",
    "~/Library/Caches/tk.zwander.samsungfirmwaredownloader",
    "~/Library/HTTPStorages/tk.zwander.samsungfirmwaredownloader",
    "~/Library/HTTPStorages/tk.zwander.samsungfirmwaredownloader.binarycookies"
  ]
end
