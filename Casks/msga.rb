# The Homebrew cask, rendered by the release workflow (.github/workflows/
# release.yml) into punarinta/homebrew-msga as Casks/msga.rb on each release:
# the version is "<MSGA_VERSION>,<release tag>", the hashes are the DMGs'
# (Apple Silicon and Intel).
cask "msga" do
  arch arm: "arm64", intel: "x86_64"

  version "52,2026-12-08"
  sha256 arm:   "3fd0fa3086d13f733664cf83fa4a9844b4f6b089b61d57e944c52e133cd3195b",
         intel: "2dc848d47be64ad0f07334f5cbed22f7d34f9b8fec8ec5dad117ffe926f13eda"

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
