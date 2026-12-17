cask "roviix" do
  version "0.4.4"
  sha256 "4f89ea7e782fd6631d420adb8062e666f1c58bb044ffc5f016bd7651135121a5"

  url "https://roviix.com/releases/download/v#{version}/Roviix-#{version}.dmg"
  name "Roviix"
  desc "Approve, steer, and hand off local coding agents from your phone and Mac"
  homepage "https://roviix.com"

  livecheck do
    url "https://roviix.com/releases/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Roviix.app"

  uninstall launchctl: [
              "ai.roviix.daemon",
              "ai.roviix.login",
            ],
            quit:      "app.roviix.shell"

  zap trash: [
    "~/.roviix/bin",
    "~/.roviix/ext",
    "~/.roviix/logs",
    "~/.roviix/daemon.json",
  ]
end
