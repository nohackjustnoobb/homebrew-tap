cask "openmissioncontrol" do
  version "1.1.4"
  sha256 "3d3fe02aca1259aed5c3384a41088d321d720dafb96d48ead29239361cff39ea"

  url "https://github.com/nohackjustnoobb/OpenMissionControl/releases/download/v#{version}/OpenMissionControl.dmg"
  name "Open Mission Control"
  desc "Open-source alternative to Mission Control Plus"
  homepage "https://github.com/nohackjustnoobb/OpenMissionControl"

  depends_on :macos

  app "Open Mission Control.app"

  # Silently remove the quarantine tag post-installation
  postflight_steps do
    run "/usr/bin/xattr",
        args:         [
          "-r", "-d", "com.apple.quarantine",
          "{{appdir}}/Open Mission Control.app"
        ],
        # Prevents installation from failing if the user already stripped it
        must_succeed: false,
        sudo:         false
  end

  zap trash: [
    "~/Library/Application Support/Open Mission Control",
    "~/Library/Preferences/*OpenMissionControl*.plist",
  ]
end
