# Pointman's Homebrew formula (MB-1117), for pointman-ai/homebrew-tap: the release workflow
# (.github/workflows/local-release.yml) fills in the version and each build's sha256.
class Pointman < Formula
  desc "Board where you and your agents work, on your own machine"
  homepage "https://github.com/pointman-ai/pointman"
  version "0.6.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pointman-ai/pointman-releases/releases/download/pointman-0.6.8/pointman-0.6.8-macos-arm64.tar.gz"
      sha256 "ab402a8487f816732cd24c2273e74f762d4291199f9c1aec863687e4e49b17c2"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/pointman-ai/pointman-releases/releases/download/pointman-0.6.8/pointman-0.6.8-linux-x86_64.tar.gz"
      sha256 "a453be4dbca2a1169eb23083a3db29d5e1380eddffe1bae853c81122527b3d98"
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
