cask "roviix" do
  version "0.3.5"
  sha256 "54c02d859817a72286e503953446bad73a546e87e340c9aca00a09e88fe9e92b"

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
