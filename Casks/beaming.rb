cask "beaming" do
  version "0.5.0,10"
  sha256 "5c269fffdfda63ef069ecc2a7fb005cc9c266f55c99c82fc84ea0c62c15c7f42"

  url "https://github.com/dungngminh/beaming_release/releases/download/v#{version.csv.first}%2B#{version.csv.second}/Beaming-#{version.csv.first}%2B#{version.csv.second}.dmg"
  name "Beaming"
  desc "Mirror and control Android phones and mirror iPhones"
  homepage "https://trybeaming.app/"

  livecheck do
    url "https://github.com/dungngminh/beaming_release/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  # Android devices need adb; the app looks for it in the usual places.
  depends_on cask: "android-platform-tools"
  depends_on macos: :sequoia

  app "Beaming.app"

  zap trash: [
    "~/Library/Application Support/Beaming",
    "~/Library/Caches/me.komkatstudio.beaming",
    "~/Library/HTTPStorages/me.komkatstudio.beaming",
    "~/Library/HTTPStorages/me.komkatstudio.beaming.binarycookies",
    "~/Library/Preferences/me.komkatstudio.beaming.plist",
  ]
end

