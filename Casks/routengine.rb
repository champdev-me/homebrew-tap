cask "routengine" do
  version "1.2.4"
  sha256 "8f4258732790bd0e577e9809a5290cfa03d9d3756e341b6ccce4e9ebc17cbfea"

  url "https://routengine.net/download/RoutEngine-#{version}.dmg"
  name "RoutEngine"
  desc "Choose which network adapter each app uses"
  homepage "https://routengine.net"

  livecheck do
    url "https://routengine.net/changelog.txt"
    regex(/^##\s+v?(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :ventura

  app "RoutEngine.app"

  # The app is not notarized by Apple (no Developer ID), so macOS would block its first start.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/RoutEngine.app"],
                   must_succeed: false
  end

  # Start at sign-in (Settings) adds a login item, a root-owned copy of the app and a sudoers rule for that copy.
  uninstall launchctl: "net.routengine.app",
            delete:    [
              "/etc/sudoers.d/routengine-app",
              "/Library/RoutEngine",
            ]

  zap trash: [
    "~/Library/Application Support/routengine",
    "~/Library/Caches/routengine",
  ]

  caveats <<~EOS
    RoutEngine asks for your password once per launch, to create its virtual network adapter,
    unless Start at sign-in is ticked in its Settings.
  EOS
end
