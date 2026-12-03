cask "roviix" do
  version "0.3.4"
  sha256 "09fbc7ffd3531a635c232937b8a2328a616b724a2d67199bd489aff038d215e6"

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
