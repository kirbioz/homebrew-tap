cask "limestone" do
  version "0.1.0"
  sha256 :no_check # Replace with `shasum -a 256 Limestone-X.Y.Z.dmg` when cutting a release.

  url "https://github.com/kirbioz/limestone-releases/releases/download/v#{version}/Limestone-#{version}.dmg"
  name "Limestone"
  desc "Local-first macOS personal logistics hub"
  homepage "https://github.com/kirbioz/limestone-releases"

  depends_on macos: ">= :sonoma"

  app "Limestone.app"

  # Never zap ~/Library/Application Support/Limestone/ unless the user explicitly runs --zap.
  zap trash: [
    "~/Library/Application Support/Limestone",
    "~/Library/Preferences/com.travisdelaney.limestone.plist",
  ]
end
