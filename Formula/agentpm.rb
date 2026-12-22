class Agentpm < Formula
  desc "AgentPM CLI"
  homepage "https://github.com/agentpm-dev/cli"
  version "0.1.49"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agentpm-dev/cli/releases/download/v0.1.49/agentpm-aarch64-apple-darwin.tar.gz"
      sha256 "d1cf71539c8d1d56dfc7e9c2ed2f0ccdf6143f7ff5ccc1de32f6081a16ed3109"
    else
      url "https://github.com/agentpm-dev/cli/releases/download/v0.1.49/agentpm-x86_64-apple-darwin.tar.gz"
      sha256 "5ff75c004e7535ec2f4f66cba5497b0df95491166ad723a379c8982841ef4e38"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agentpm-dev/cli/releases/download/v0.1.49/agentpm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e73a528e8b9717cee6553be57dfe88591cb01318f31cb4663895d24b24a7804"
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
