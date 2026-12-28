cask "ghostty-dock" do
  version "1.0.491"
  sha256 "023c639c7f34a1182d9cfed57eeae31ae28693ec67fbed1fdf99d56d4a797e60"

  url "https://github.com/andrewbakercloudscale/ghossty-dock/releases/download/v#{version}/Ghostty-Dock-#{version}.zip"
  name "Ghostty Dock"
  desc "Ghostty terminal with a sidebar for running many Claude Code and Codex sessions"
  homepage "https://github.com/andrewbakercloudscale/ghossty-dock"

  # The app updates itself; brew upgrade leaves it alone unless --greedy.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Ghostty Dock/Ghostty Dock.app"

  # On first launch the app runs its bundled installer (hooks, CLI, LaunchAgent).
  uninstall launchctl: "consulting.cloudscale.ghosttydock",
            quit:      "consulting.cloudscale.ghosttydock"

  zap trash: [
    "~/.config/claude-panel",
    "~/.local/state/ghostty-dock",
    "~/Library/Caches/consulting.cloudscale.ghosttydock",
    "~/Library/HTTPStorages/consulting.cloudscale.ghosttydock",
    "~/Library/Preferences/consulting.cloudscale.ghosttydock.plist",
    "~/Library/Saved Application State/consulting.cloudscale.ghosttydock.savedState",
  ]

  caveats <<~EOS
    Open Ghostty Dock once: it installs its Claude Code hooks and the
    ghostty-dock command. To remove those too before uninstalling, run
      "/Applications/Ghostty Dock.app/Contents/Resources/setup/install.sh" --uninstall
  EOS
end
