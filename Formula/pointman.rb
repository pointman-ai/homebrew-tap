# Pointman's Homebrew formula (MB-1117), for pointman-ai/homebrew-tap: the release workflow
# (.github/workflows/local-release.yml) fills in the version and each build's sha256.
class Pointman < Formula
  desc "Board where you and your agents work, on your own machine"
  homepage "https://github.com/pointman-ai/pointman"
  version "0.6.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pointman-ai/pointman-releases/releases/download/pointman-0.6.6/pointman-0.6.6-macos-arm64.tar.gz"
      sha256 "02f8ffd0c534fee555b3303c2c7bfdee8eefb5f85fcc1eefbaf9de59c2bf2d68"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/pointman-ai/pointman-releases/releases/download/pointman-0.6.6/pointman-0.6.6-linux-x86_64.tar.gz"
      sha256 "2e2b78765058fdc201184db176abf909067498354ecd5a923f3f19e97e96a625"
    end
  end

  def install
    bin.install "pointman"
  end

  def caveats
    <<~EOS
      Start a board on this machine, with its node (both start again at login):
        mkdir -p ~/pointman && pointman up --root ~/pointman
      The node runs from ~/.local/bin/pointman-node, which `up` copies from this formula's
      pointman: `brew upgrade pointman` doesn't move it on yet.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pointman --version")
  end
end
