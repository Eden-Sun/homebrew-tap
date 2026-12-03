class AgentsManager < Formula
  desc "Web UI for Claude Code, Codex, Grok, Antigravity CLIs and API advisors"
  homepage "https://github.com/Eden-Sun/agents-manager"
  license "MIT"

  depends_on "herdr"

  on_macos do
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.3.1/agents-managerd-v0.3.1-macos-arm64.tar.gz"
      sha256 "811eecadf1685d6a6861f76665cd3fb8d8be60d7c3a06f16f276e09882f836d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.3.1/agents-managerd-v0.3.1-linux-x86_64.tar.gz"
      sha256 "902402fcc11bb5443399badfd1aec5f2e21d9b7f40497e44bb550d3b7f54efb7"
    end
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.3.1/agents-managerd-v0.3.1-linux-arm64.tar.gz"
      sha256 "1fb3bccbe4ff8f81408d5b087b182c804a77207c294381f5ac94554f718fc573"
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
