cask "openmissioncontrol" do
  version "1.2.1"
  sha256 "bace5052b45d3ff80fd848c6433ee72cb5e50267c7e5076a595c1d6bf70c0945"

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
