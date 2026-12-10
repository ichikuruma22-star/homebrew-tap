class AgentHub < Formula
  desc "Local MCP room & harness connecting 36 AI apps and 28 models"
  homepage "https://github.com/ichikuruma22-star/agent-hub"
  url "https://github.com/ichikuruma22-star/agent-hub/archive/refs/tags/v3.6.0.tar.gz"
  sha256 "d0296d05189868ccf09568cd5b60ef83b91a43fba43933e6f26c478490874e95"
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
    assert_match "3.6.0", shell_output("#{bin}/agent-hub --version")
  end
end