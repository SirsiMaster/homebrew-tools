cask "sirsi-mercury" do
  version "1.4.12"
  sha256 "0c1f15b474983098563781d241ffc52703541a30b0cf7dae73b2e2495653465c"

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
