cask "switchsmith" do
  version "1.0.0"
  sha256 "5f35d3dce1160c5dc2707ad3d90397ea8043e41f4f93fd1b2bcbec6dca6d75d9"

  url "https://github.com/navadiashrey/switchsmith/releases/download/v#{version}/Switchsmith-#{version}.zip"
  name "Switchsmith"
  desc "Real-time synthesized mechanical keyboard click sounds for macOS"
  homepage "https://github.com/navadiashrey/switchsmith"

  depends_on macos: ">= :ventura"

  app "Switchsmith.app"

  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/Switchsmith.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.local.switchsmith.plist",
  ]

  caveats <<~EOS
    Switchsmith is signed ad hoc, not notarized (that requires a paid Apple
    Developer Program membership). This cask strips the quarantine flag on
    install so Gatekeeper won't block the first launch.

    Switchsmith needs both Accessibility and Input Monitoring permission to
    detect keystrokes system-wide:
      System Settings > Privacy & Security > Accessibility
      System Settings > Privacy & Security > Input Monitoring
  EOS
end
