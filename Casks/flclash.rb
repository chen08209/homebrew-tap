cask "flclash" do
  version "0.9.6"

  on_macos do
    arch arm: "arm64", intel: "amd64"

    sha256 arm:   "ca57f25f2f24f5c5a1891951204a7ab1b41c4676b831ddeda8e8d27f0aa1a899",
           intel: "f7bd5b07b863c750656603ec85830f3a8d0389a779de2c5bdbaf4152b3cce408"

    url "https://github.com/concord-net/FlClash/releases/download/v#{version}/FlClash-#{version}-macos-#{arch}.dmg"
  end

  name "FlClash"
  desc "Multi-platform proxy client based on the Concord core"
  homepage "https://github.com/concord-net/FlClash"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "FlClash.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-rd", "com.apple.quarantine", "{{appdir}}/FlClash.app"],
        writable_paths: ["FlClash.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.follow.clash"

  zap trash: [
    "~/Library/Application Support/com.follow.clash",
    "~/Library/Caches/com.follow.clash",
    "~/Library/Preferences/com.follow.clash.plist",
    "~/Library/Saved Application State/com.follow.clash.savedState",
  ]
end
