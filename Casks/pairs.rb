cask "pairs" do
  version "1.4"
  sha256 "4eb80451e3e74b36062c2d39a6948d5adaa9e5e58991003f3880ed51f6488029"

  url "https://github.com/aminozuur/pairs/releases/download/v#{version}/Pairs.dmg"
  name "Pairs"
  desc "Auto-close brackets and quotes in every app"
  homepage "https://pairs.eftegarie.com/"

  livecheck do
    url "https://pairs.eftegarie.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Pairs.app"

  uninstall quit: "com.eftegarie.Pairs"

  zap trash: [
    "~/Library/Caches/com.eftegarie.Pairs",
    "~/Library/HTTPStorages/com.eftegarie.Pairs",
    "~/Library/Preferences/com.eftegarie.Pairs.plist",
  ]
end
