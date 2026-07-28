cask "idevice-pair" do
  version "0.1.14"
  sha256 "c510409552083b89ee4ab513d9d923c57013d16401260c525860243e5e158a84"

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
