class AgentsManager < Formula
  desc "Web UI for Claude Code, Codex, Grok, Antigravity CLIs and API advisors"
  homepage "https://github.com/Eden-Sun/agents-manager"
  license "MIT"

  depends_on "herdr"

  on_macos do
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.2.0/agents-managerd-v0.2.0-macos-arm64.tar.gz"
      sha256 "c92837f102eb0ef5a8135930b4e23af208f1d77ac52f2731c1c4c281ed265aa5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.2.0/agents-managerd-v0.2.0-linux-x86_64.tar.gz"
      sha256 "ec1cd3bd01d0ee0263e64d3fe881ca68d0c435d342ce721a6a93223f7943aa29"
    end
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.2.0/agents-managerd-v0.2.0-linux-arm64.tar.gz"
      sha256 "b42cb024a1d73a70f6ef34357a310b32968bc6cb7576a01e516ce07ec48634c4"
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
