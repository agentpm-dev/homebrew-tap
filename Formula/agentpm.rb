class Agentpm < Formula
  desc "AgentPM CLI"
  homepage "https://github.com/agentpm-dev/cli"
  version "0.1.48"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agentpm-dev/cli/releases/download/v0.1.48/agentpm-aarch64-apple-darwin.tar.gz"
      sha256 "8d62efa1660ec725245fb96380ea3494d2861175addac1dfc770b126175c0b59"
    else
      url "https://github.com/agentpm-dev/cli/releases/download/v0.1.48/agentpm-x86_64-apple-darwin.tar.gz"
      sha256 "8d47de1702602a354f19ce855d46450715e0d05033873e6b2beb5645a5c8cde5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agentpm-dev/cli/releases/download/v0.1.48/agentpm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68c442684515c6f50393da2c3af736c5874a11eac17e00a70eeeebb449f54277"
    else
      odie "Unsupported architecture"
    end
  end

  def install
    bin.install "agentpm"
  end

  test do
    output = shell_output("#{bin}/agentpm --version")
    assert_match "agentpm", output
  end
end
