class LidTooling < Formula
  desc "CLI and MCP server for Linked-Intent Development"
  homepage "https://github.com/EtaCassiopeia/lid-tooling"
  version "0.4.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.0/lid-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "dfd43d4553c26cd69216f162c3d020f17486ab84f24aa1871de23afc5c8818dd"
    end
    on_intel do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.0/lid-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "9503c78b7db57491d6702aa927ea0615e203675f6037361d01ebac45938b7db3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.0/lid-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c122bdc0def12044800c295c436377bf0ba4758e4638c91c94ce5eaa082d8eed"
    end
    on_arm do
      url "https://github.com/EtaCassiopeia/lid-tooling/releases/download/v0.4.0/lid-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18ac69af397b452b0f4b8e8ad7b0ac7206eddb8425642d87c6db3ef763db6386"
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
