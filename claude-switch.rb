class ClaudeSwitch < Formula
  desc "A blazingly fast profile manager for Claude Code"
  homepage "https://github.com/THANYAPHISIT1/claude-switch"
  license "MIT"
  version "0.11.2"

  on_arm do
    url "https://github.com/THANYAPHISIT1/claude-switch/releases/download/v0.11.2/claude-switch-aarch64-apple-darwin.tar.gz"
    sha256 "3b06d95f29679861287aa33e2868fb9b18d733b8425dfb1ad65592d942c27c16"
  end

  on_intel do
    url "https://github.com/THANYAPHISIT1/claude-switch/releases/download/v0.11.2/claude-switch-x86_64-apple-darwin.tar.gz"
    sha256 "4393c106bec4caa4e9aa545b66f86e6e9ea30e045efcc53713290d94a7790b0e"
  end

  def install
    bin.install "claude-switch"
  end

  test do
    assert_match "Error", shell_output("#{bin}/claude-switch work 2>&1", 1)
  end
end
