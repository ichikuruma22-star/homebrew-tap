class AgentHub < Formula
  desc "Local MCP room & harness connecting 36 AI apps, CDP browser Design Mode, and 28 models"
  homepage "https://github.com/ichikuruma22-star/agent-hub"
  url "https://github.com/ichikuruma22-star/agent-hub/archive/refs/tags/v3.7.0.tar.gz"
  sha256 "1c0f387866afecbc71f1a58fa72ba530d90affb94ec1188207d23a1c7b04395d"
  license "MIT"

  depends_on "node"

  def install
    libexec.install %w[
      cli.mjs
      mcp-stdio.mjs
      package.json
      src
      scripts
      commands
      GEMINI.md
      gemini-extension.json
      README.md
      LICENSE
    ]

    (bin/"agent-hub").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" --no-warnings "#{libexec}/cli.mjs" "$@"
    EOS
    chmod 0755, bin/"agent-hub"

    (bin/"agent-hub-mcp").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" --no-warnings "#{libexec}/mcp-stdio.mjs" "$@"
    EOS
    chmod 0755, bin/"agent-hub-mcp"
  end

  test do
    assert_match "3.7.0", shell_output("#{bin}/agent-hub --version")
  end
end