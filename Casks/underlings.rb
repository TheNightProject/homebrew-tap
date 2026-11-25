cask "underlings" do
  version "1.7.0"
  sha256 "e17c72728f6909852a46f5e4efdc0215296a9bb162c41db04e595e5ba74ab1b0"

  url "https://github.com/TheNightProject/underlings/releases/download/v#{version}/Underlings-#{version}-arm64.zip"
  name "Underlings"
  desc "Merge requests, tickets and a team of Claude Code agents in a little 3D office"
  homepage "https://github.com/TheNightProject/underlings"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "Underlings.app"

  # The app is not notarised by Apple yet, so macOS would refuse to open it while it is quarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Underlings.app"], must_succeed: false
  end

  uninstall quit: "com.thenightproject.underlings"

  zap trash: [
    "~/.config/underlings",
    "~/.local/state/underlings",
    "~/Library/Application Support/Underlings",
    "~/Library/Logs/Underlings",
  ]

  caveats <<~EOS
    Underlings runs every agent as Claude Code on your account, so install Claude Code and sign in:
      claude auth login
  EOS
end
