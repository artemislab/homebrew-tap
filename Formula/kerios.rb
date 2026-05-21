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
      sha256 "361f532a1e51b0853d1097923e9e7e23ceb93a368f9fe120b7cfb25c4d2902c0"
    else
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ad16d93cb842ff8b06fcefb708307252dc0ee31fb05ab8e3ce66f4105a08895c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b1e6cc0dbf05fc037b5a4e554c4473d215a8e8242e726988857f96803961192"
    else
      url "https://github.com/artemislab/kerios/releases/download/v0.1.0/kerios-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eff470bed253043452bc254480d9a26663621a3191ec836e82562f3ce9475d4c"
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
