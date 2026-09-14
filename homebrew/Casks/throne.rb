cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.4"
  sha256 arm:   "ef9fb2209088701e4926d3520712c6b6f737b81d8b6c40e139b7a913840f48eb",
         intel: "09dc2b830d0967bd7dfb6028c6ed513ac82ed1aaf0082f4b2b5ec326b8636f8a"

  url "https://github.com/throneproj/Throne/releases/download/#{version}/Throne-#{version}-macos-#{arch}.zip"
  name "Throne"
  desc "Proxy Utility for macOS"
  homepage "https://throneproj.github.io"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  app "Throne/Throne.app", target: "Throne.app"

  preflight_steps do
    run "xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/Throne/Throne.app"]
  end

  postflight_steps do
    set_ownership "Throne.app/Contents/MacOS/ThroneCore", base: :appdir, user: "root", group: "wheel"
    set_permissions "Throne.app/Contents/MacOS/ThroneCore", "u+w", base: :appdir
  end

  uninstall_preflight_steps do
    set_ownership "Throne.app/Contents/MacOS/ThroneCore", base: :appdir
  end

  uninstall quit: "Throne"

  zap trash: [
    "~/Library/Preferences/Throne"
  ]
end
