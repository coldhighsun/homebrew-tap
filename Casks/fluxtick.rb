cask "fluxtick" do
  version "0.6.0"
  sha256 "9dd49f8a2cd3c9f2b96a59503050c210ac0dd4397dc107dad85754c94f0a894f"

  url "https://github.com/coldhighsun/FluxTick/releases/download/v#{version}/FluxTick-v#{version}-osx-arm64.dmg"
  name "FluxTick"
  desc "Floating widget for tracking multiple financial markets"
  homepage "https://github.com/coldhighsun/FluxTick"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "FluxTick.app"

  # The app is only signed ad hoc, so drop the quarantine flag that would make Gatekeeper block it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/FluxTick.app"]
  end

  zap trash: "~/.config/FluxTick"
end
