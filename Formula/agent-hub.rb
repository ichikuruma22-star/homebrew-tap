class AgentHub < Formula
  desc "Local MCP room & harness connecting 35 AI apps and 28 models"
  homepage "https://github.com/ichikuruma22-star/agent-hub"
  url "https://github.com/ichikuruma22-star/agent-hub/archive/refs/tags/v3.0.1.tar.gz"
  sha256 "aa5bd3b4adc1a3937a9e2dd9f6ce8676d901cd728a7ca3a7c3c4a5961c044e24"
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
    assert_match "3.0.1", shell_output("#{bin}/agent-hub --version")
  end
end
