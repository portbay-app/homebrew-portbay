cask "portbay" do
  version "0.1.10"
  on_arm do
    sha256 "3323eb9c98e7eec07fe79f07809ca427f75689dec4fce21e63c8a5f2ee40c344"
    url "https://github.com/portbay-app/portbay/releases/download/v0.1.10/PortBay_0.1.10_aarch64.dmg"
  end
  on_intel do
    sha256 "c44c081bed1fd8674fffa083e064b90e10e12dde7d368854d7d1055a920932d3"
    url "https://github.com/portbay-app/portbay/releases/download/v0.1.10/PortBay_0.1.10_x86_64.dmg"
  end
  name "PortBay"

  depends_on macos: ">= :big_sur"
  desc "Run AI coding agents in a real local dev environment with HTTPS .test hosts"
  homepage "https://portbay.app"

  app "PortBay.app"
  binary "#{appdir}/PortBay.app/Contents/MacOS/portbay"

  zap trash: [
    "~/Library/Application Support/com.portbay-app.portbay",
    "~/Library/Application Support/PortBay",
    "~/Library/Caches/com.portbay-app.portbay",
    "~/Library/Logs/PortBay",
    "~/Library/Preferences/com.portbay-app.portbay.plist",
    "~/Library/WebKit/com.portbay-app.portbay",
  ]
end
