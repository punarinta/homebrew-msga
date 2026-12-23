# The Homebrew cask, rendered by the release workflow (.github/workflows/
# release.yml) into punarinta/homebrew-msga as Casks/msga.rb on each release:
# the version is "<MSGA_VERSION>,<release tag>", the hashes are the DMGs'
# (Apple Silicon and Intel).
cask "msga" do
  arch arm: "arm64", intel: "x86_64"

  version "55,2026-12-23"
  sha256 arm:   "8ad1723b0332d962cb14dbffc42804d7016fdf275e0d103cfa06a71eaac74231",
         intel: "a7281630810eb67657d1ad9b7e7788e1d6fa87ebf44a86eff9099df7aed72d36"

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
