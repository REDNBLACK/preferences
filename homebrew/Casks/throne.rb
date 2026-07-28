cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.1"
  sha256 arm:   "0c9080458e83a3cfc163befbf916935caee07449b8712297ace6a11103c85f5f",
         intel: "da4815f198ef2970a3d8167fc476e2c984ee92c6e742614bb37386238e18754b"

  url "https://github.com/throneproj/Throne/releases/download/#{version}/Throne-#{version}-macos-#{arch}.zip"
  name "Throne"
  desc "Proxy Utility for macOS"
  homepage "https://throneproj.github.io"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  app "Throne/Throne.app", target: "Throne.app"

  preflight do
    system_command "xattr",
               args: ["-d", "com.apple.quarantine", "#{staged_path}/Throne/Throne.app"],
               sudo: false
  end

  postflight do
    set_ownership "#{appdir}/Throne.app/Contents/MacOS/ThroneCore", user: "root", group: "wheel"
    set_permissions "#{appdir}/Throne.app/Contents/MacOS/ThroneCore", "u+w"
  end

  uninstall_preflight do
    set_ownership "#{appdir}/Throne.app/Contents/MacOS/ThroneCore"
  end

  uninstall quit: "Throne"

  zap trash: [
    "~/Library/Preferences/Throne"
  ]
end
