class AgentsManager < Formula
  desc "Web UI for Claude Code, Codex, Grok, Antigravity CLIs and API advisors"
  homepage "https://github.com/Eden-Sun/agents-manager"
  license "MIT"

  depends_on "herdr"

  on_macos do
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.3.2/agents-managerd-v0.3.2-macos-arm64.tar.gz"
      sha256 "9bd331ef0e518444a7d587340422a8862c0b40218edc595f508558008e465d92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.3.2/agents-managerd-v0.3.2-linux-x86_64.tar.gz"
      sha256 "d68eba3b78f33ec5026596859f9f8189dd3fcb778b0d80ad34530e865b1f37da"
    end
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.3.2/agents-managerd-v0.3.2-linux-arm64.tar.gz"
      sha256 "07fe0c3c4bc2c824fc231fd4b7bd55a94adafbd1082bd31ef5a174d0cfa1055e"
    end
  end

  def install
    bin.install "agents-managerd"
  end

  service do
    run [opt_bin/"agents-managerd", "serve"]
    keep_alive true
    # herdr 由 Homebrew 裝；agent CLI 常裝在 ~/.local/bin（claude）等使用者目錄
    environment_variables PATH: "#{Dir.home}/.local/bin:#{std_service_path_env}"
    log_path var/"log/agents-manager.log"
    error_log_path var/"log/agents-manager.log"
  end

  def caveats
    <<~EOS
      Start the daemon:
        agents-managerd serve            # or: brew services start agents-manager
      Then open http://127.0.0.1:7788
      Config and data live in ~/.config/agents-manager/.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agents-managerd --version")
  end
end
