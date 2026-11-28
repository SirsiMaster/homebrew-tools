cask "sirsi-mercury" do
  version "1.4.11"
  sha256 "c5ccc319deaef4dbf890a413d1a790b89f1d647fb219babf84e46a850ada0971"

  url "https://github.com/SirsiMaster/sirsi-mercury/releases/download/v#{version}/sirsi-mercury-#{version}.pkg"
  name "Sirsi Mercury"
  desc "Thunderbolt transport, RDMA pool daemons and menu bar helper"
  homepage "https://github.com/SirsiMaster/sirsi-mercury"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  # Mercury's own Developer ID-signed, notarized pkg. Its postinstall does the root setup
  # (PATH links, `sirsi-mercury rdma-pool install` and the pool survey daemon) behind the
  # standard macOS install authorization.
  pkg "sirsi-mercury-#{version}.pkg"

  uninstall script:  {
              executable: "/usr/local/sirsi/mercury/share/uninstall.sh",
              sudo:       true,
            },
            pkgutil: "ai.sirsi.mercury"

  zap trash: "~/.config/sirsi/mercury.json"
end
