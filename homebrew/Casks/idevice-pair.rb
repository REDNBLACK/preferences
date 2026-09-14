cask "idevice-pair" do
  version "1.1.0"
  sha256 "9ff54171dccdb0a9b0e72ec89e43a479823c53ee54c2121fe9f053cc2cb940ce"

  url "https://github.com/jkcoxson/idevice_pair/releases/download/v#{version}/idevice_pair--macos-universal.dmg"
  name "iDevice Pair"
  desc "A cross-platform GUI application for managing iOS device pairing and wireless debugging"
  homepage "https://github.com/jkcoxson/idevice_pair"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  app "idevice_pair.app", target: "iDevice Pair.app"
end
