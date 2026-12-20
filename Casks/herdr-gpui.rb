cask "herdr-gpui" do
  version "20261220.350"
  sha256 "6e18af2e6e4b381508594fda3f43d5c4a375a8b4cd1e6ce5ff21889642a642b9"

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
