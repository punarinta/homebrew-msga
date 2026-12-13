# The Homebrew cask, rendered by the release workflow (.github/workflows/
# release.yml) into punarinta/homebrew-msga as Casks/msga.rb on each release:
# the version is "<MSGA_VERSION>,<release tag>", the hashes are the DMGs'
# (Apple Silicon and Intel).
cask "msga" do
  arch arm: "arm64", intel: "x86_64"

  version "53,2026-12-13"
  sha256 arm:   "695e2d6dbdc595f8e9182a66e13d605de6a6d8fa125b577c8dced43a5995376b",
         intel: "189d6fb97d34dd74c158b4a7f4d3384fbad6e36ca19f60472672f01c84ee123d"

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
