cask "altero" do
  version "0.1.4"
  sha256 "789bf19c1a2127e4454f11c7dab9afbc959e3596f8d6b14e05ebc2fe4f578525"

  url "https://github.com/ferhan/Altero/releases/download/v#{version}/Altero-#{version}.dmg"
  name "Altero"
  desc "Claude Code account switcher with menu bar app, widget and CLI"
  homepage "https://github.com/ferhan/Altero"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Altero.app"
  binary "#{appdir}/Altero.app/Contents/Helpers/AlteroEngine.app/Contents/MacOS/altero"

  # Stop the menu bar and backend before the app bundle is replaced or removed:
  # the engine imports Python modules lazily from inside the app.
  uninstall launchctl: [
              "com.fullcontextlabs.altero.auto",
              "com.fullcontextlabs.altero.menubar",
            ],
            quit:      "com.fullcontextlabs.altero"

  # ~/.altero (accounts, credentials, settings, menubar_settings.json) and the
  # "altero" PATH block in ~/.zprofile are deliberately NOT removed.
  zap trash: [
    "~/Library/Containers/com.fullcontextlabs.altero.widget",
    "~/Library/LaunchAgents/com.fullcontextlabs.altero.auto.plist",
    "~/Library/LaunchAgents/com.fullcontextlabs.altero.menubar.plist",
    "~/Library/Logs/com.fullcontextlabs.altero.auto.err",
    "~/Library/Logs/com.fullcontextlabs.altero.auto.log",
    "~/Library/Logs/com.fullcontextlabs.altero.menubar.err",
    "~/Library/Logs/com.fullcontextlabs.altero.menubar.log",
  ]
end
