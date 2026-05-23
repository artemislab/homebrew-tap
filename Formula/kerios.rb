# Homebrew formula for Kerios — agent governance for AI coding assistants.
#
# Install:  brew install artemislab/tap/kerios
# Upgrade:  brew upgrade kerios
# Uninstall: brew uninstall kerios

class Kerios < Formula
  desc "Sync AI assistant configs (Claude Code, Codex, ...) from a git repo"
  homepage "https://github.com/artemislab/kerios"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "df587a6a5aed1714d9a75886db8abcdcb516ff86431e59854231392289258679"
    else
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "904cdc7a384e8337fb2d24219315cec8ff17ba26061c36a101bdd507a32efaf2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdd9ae47c505483370a192e14dbef65763f95e1234ca3fe992fca1b9e7a60b17"
    else
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25d6ccdc512ab58a42117f1cfa073167d60eaf457cd695ef6e3966c163d8ac91"
    end
  end

  def install
    bin.install "kerios"
  end

  def caveats
    <<~EOS
      To run the sync daemon as a launchd / systemd service:
          kerios install > ~/Library/LaunchAgents/io.artemislab.kerios.plist   # macOS
          kerios install > ~/.config/systemd/user/kerios.service                # Linux

      Then load it:
          launchctl load ~/Library/LaunchAgents/io.artemislab.kerios.plist     # macOS
          systemctl --user enable --now kerios                                  # Linux

      First-time configuration:
          kerios enroll <bootstrap-url> --team <name> --user <name>

      See: https://github.com/artemislab/kerios#configure
    EOS
  end

  test do
    assert_match "kerios", shell_output("#{bin}/kerios --version")
  end
end
