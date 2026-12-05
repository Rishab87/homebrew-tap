cask "tarn" do
  version "0.4.1,13"
  sha256 "b5b39aa4476f3d648fb40ddfc740dce715a3a2ee4f5bbbf06e3a3f71c7d671d6"

  url "https://github.com/Rishab87/tarn/releases/download/v#{version.csv.first}-#{version.csv.second}/Tarn.dmg"
  name "Tarn"
  desc "Private AI that runs open models on your own computer"
  homepage "https://www.tarndesk.com/"

  livecheck do
    url "https://github.com/Rishab87/tarn/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tarn.app"

  uninstall quit: "app.tarn.mac"

  zap trash: [
    "~/Library/Application Support/Tarn",
    "~/Library/Caches/app.tarn.mac",
    "~/Library/HTTPStorages/app.tarn.mac",
    "~/Library/Preferences/app.tarn.mac.plist",
    "~/Library/WebKit/app.tarn.mac",
  ]
end
