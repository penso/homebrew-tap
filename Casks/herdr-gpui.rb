cask "herdr-gpui" do
  version "20261211.129"
  sha256 "60e2fa2fa195da2b5bf2d64d168fe3417c2397d529c8be4d652af2d38f9cbe25"

  url "https://github.com/sheprd-labs/sheprd/releases/download/v#{version}/Sheprd-#{version}-universal-apple-darwin.dmg"
  name "Sheprd"
  desc "Sheprd native workspace for coding agents and terminals"
  homepage "https://sheprd.org"

  depends_on macos: :sonoma

  # The deployed updater reopens this path after upgrading the legacy cask.
  app "Sheprd.app", target: "Herdr.app"
  binary "#{appdir}/Herdr.app/Contents/MacOS/sheprd"
  # The terminal core another Sheprd reaches over SSH, on PATH too.
  binary "#{appdir}/Herdr.app/Contents/MacOS/herdr-core"
end
