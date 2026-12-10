class LidTooling < Formula
  desc "CLI and MCP server for Linked-Intent Development"
  homepage "https://github.com/EtaCassiopeia/lid-tooling"
  version "0.4.1"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.1/lid-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "ac13ab3b7d366936b7c5a9fd55049277f87d9a05baee8967af544ad8ef0d40a7"
    end
    on_intel do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.1/lid-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "c0bff70e1cd3d725f3fba4dea537ea1689f6b7129580a4910b497a77ecec11fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.1/lid-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "462a28dda5f0377bbcd0e8537fb992097685fa968fd8649748937c508c9636b9"
    end
    on_arm do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.1/lid-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e828ad7a3a433be19ba8d11d45ca4fe7761da9c69f595a92372ab20e5e6b1e0c"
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
