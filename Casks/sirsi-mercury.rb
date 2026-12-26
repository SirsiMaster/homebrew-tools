cask "sirsi-mercury" do
  version "1.4.20"
  sha256 "a69315ac1b32055f16c6ee1ec8f5a373dabb44c7e7a1e55cc7a01ef36336c249"

  # Public, release-only repo (no source): downloads need no GitHub login.
  url "https://github.com/SirsiMaster/sirsi-mercury-releases/releases/download/v#{version}/sirsi-mercury-#{version}.pkg"
  name "Sirsi Mercury"
  desc "Thunderbolt transport, RDMA pool daemons and menu bar helper"
  homepage "https://github.com/SirsiMaster/sirsi-mercury-releases"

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
