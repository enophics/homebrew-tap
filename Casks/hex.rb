cask "hex" do
  version "3.5.2"
  sha256 "76ba18a28c0d9ac7de14f9378205cc30d969732b9d5c10174c6a9f2e8d9ad250"

  url "https://enophic.com/release/hex/files/76ba18a28c0d9ac7de14f9378205cc30d969732b9d5c10174c6a9f2e8d9ad250/Hex.dmg"
  name "Hex"
  desc "Local voice dictation"
  homepage "https://enophic.com/hex/"

  livecheck do
    url "https://enophic.com/release/hex/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hex.app"
  binary "#{appdir}/Hex.app/Contents/MacOS/hex"

  uninstall quit: "enophic.hex"

  zap trash: [
    "~/.config/hex",
    "~/Library/Application Support/hex",
    "~/Library/Caches/enophic.hex",
    "~/Library/HTTPStorages/enophic.hex",
    "~/Library/Preferences/enophic.hex.plist",
    "~/Library/Saved Application State/enophic.hex.savedState",
  ]
end
