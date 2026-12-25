cask "openmissioncontrol" do
  version "1.2.2"
  sha256 "b716cbd81f8e7bd5a860d81a3d069339e8ff18e412843a19c09c8b0d3ed70107"

  url "https://github.com/nohackjustnoobb/OpenMissionControl/releases/download/v#{version}/OpenMissionControl.dmg"
  name "Open Mission Control"
  desc "Open-source alternative to Mission Control Plus"
  homepage "https://github.com/nohackjustnoobb/OpenMissionControl"

  auto_updates true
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
