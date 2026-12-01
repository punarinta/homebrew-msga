# The Homebrew cask, rendered by the release workflow (.github/workflows/
# release.yml) into punarinta/homebrew-msga as Casks/msga.rb on each release:
# the version is "<MSGA_VERSION>,<release tag>", the hashes are the DMGs'
# (Apple Silicon and Intel).
cask "msga" do
  arch arm: "arm64", intel: "x86_64"

  version "50,2026-12-01"
  sha256 arm:   "a0ff40abf814fca852f3398f253d5918e22ef72addf164922486d8450329823b",
         intel: "f5465a52726b792954b42f031d5bbcd6072b178a1eb2e34ee5e4623d055f4690"

  url "https://github.com/punarinta/make-slack-great-again/releases/download/#{version.csv.second}/msga-macos-#{arch}.dmg"
  name "msga"
  desc "Fast native client for Slack"
  homepage "https://msga.app/"

  # The app updates itself; `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  depends_on macos: :sonoma

  app "msga.app"

  zap trash: [
    "~/Library/Application Support/msga",
    "~/Library/Caches/msga",
    "~/Library/Preferences/com.msga.msga.plist",
    "~/Library/Preferences/com.nisdos.msga.plist",
  ]

  caveats <<~EOS
    msga is not notarized by Apple. On first launch macOS blocks it: open
    System Settings → Privacy & Security and click "Open Anyway".
  EOS
end
