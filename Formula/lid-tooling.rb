class LidTooling < Formula
  desc "CLI and MCP server for Linked-Intent Development"
  homepage "https://github.com/EtaCassiopeia/lid-tooling"
  version "0.5.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.5.0/lid-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2f2c0fb3da26549018395531f92b9720e79714f7fd93cc4c60a1671df033f1a8"
    end
    on_intel do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.5.0/lid-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "94ab8ef2db55868ba56b2410e14353501533e755510e2254c5fd4d7e3a725302"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.5.0/lid-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ea9dc43361db4f476348d602022e206adb3ee9872a1dea1b5f20a935ba33dc9"
    end
    on_arm do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.5.0/lid-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d38d9f6c5d54b995e18337454b9637ebd93409838e0490f8f897dae9e03395cd"
    end
  end

  def install
    bin.install "lidc"
    bin.install "lid-mcp"
    bin.install "lid-lsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lidc --version")
  end
end
