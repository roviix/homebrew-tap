cask "roviix" do
  version "0.4.10"
  sha256 "8f9dda3451a2a90992320300509abd93c2991ca4559d64e614bfa49cdef95b76"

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
