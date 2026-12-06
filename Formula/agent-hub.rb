class AgentHub < Formula
  desc "Local MCP room & harness connecting 35 AI apps and 28 models"
  homepage "https://github.com/ichikuruma22-star/agent-hub"
  url "https://github.com/ichikuruma22-star/agent-hub/archive/refs/tags/v3.0.2.tar.gz"
  sha256 "ba73f9531e0828894b3783027845a2db635c515ccdbed2a054a2da491dba43a3"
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
    assert_match "3.0.2", shell_output("#{bin}/agent-hub --version")
  end
end
