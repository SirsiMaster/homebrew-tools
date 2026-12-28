cask "sirsi-mercury" do
  version "1.4.24"
  sha256 "8656d17c5f1fb3d8233556b077b565cf2461015c9c0ae8ac4533f0e4f40a8238"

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
