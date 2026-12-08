# Cask for voicemill: local English speech output for Claude Code as an app in the menu bar.
#
# Installation: brew install --cask fidpa/voicemill/voicemill
#
# version and sha256 are set by release.yml in the repo fidpa/voicemill (job "Update the cask in
# the tap") with every release; everything else here is changed by hand only. The url must
# match the name of the asset (voicemill-X.Y.Z.dmg), otherwise the job aborts. Until the first
# release with a DMG, version and sha256 are placeholders.

cask "voicemill" do
  version "0.11.0"
  sha256 "dfd57cfc3afc3f5ef53f7c2df3a3f13c4de8c41b7ee3dd3deb3aae01cdb6e633"

  url "https://github.com/fidpa/voicemill/releases/download/v#{version}/voicemill-#{version}.dmg"
  name "voicemill"
  desc "Local English speech output for Claude Code"
  homepage "https://github.com/fidpa/voicemill"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "voicemill.app"

  uninstall quit: "io.github.fidpa.voicemill"

  # Only what belongs to the app alone; cache, log, settings and the models of Hugging Face it
  # shares with a clone of the repo, so they stay
  zap trash: "~/Library/Preferences/io.github.fidpa.voicemill.plist"

  caveats <<~EOS
    Before uninstalling, choose "Conversation mode, Remove …" in the menu of voicemill.
    Otherwise the entries stay in the settings of Claude Code; they then end quietly.
  EOS
end
