cask "roviix" do
  version "0.3.1"
  sha256 "8a41dd5384b703d29ecfec66ba3993cc59f70ca9285be05855256308ccce8173"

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
