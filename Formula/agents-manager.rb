class AgentsManager < Formula
  desc "Web UI for Claude Code, Codex, Grok, Antigravity CLIs and API advisors"
  homepage "https://github.com/Eden-Sun/agents-manager"
  version "0.5.0"
  license "MIT"

  depends_on "herdr"

  on_macos do
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.5.0/agents-managerd-v0.5.0-macos-arm64.tar.gz"
      sha256 "3387d54dc7a85485116483c954fa8723a9890eaaf1ae556e70c5e83b9146f950"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.5.0/agents-managerd-v0.5.0-linux-x86_64.tar.gz"
      sha256 "4508826f0c4e7893517375e1f50b9fad53e6461b4eb0292adf9904a5cd72a822"
    end
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.5.0/agents-managerd-v0.5.0-linux-arm64.tar.gz"
      sha256 "be18a2d6052cfa7346dd9c25662cc6b2523fffaedb48d4e31ded84d21728d5d6"
    end
  end

  def install
    bin.install "agents-managerd"
    doc.install "THIRD_PARTY_NOTICES.md"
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
      Upgrading from 0.3.2? Stop the service and back up your data first.
      Upgrade directly to 0.5.0. Keep the automatic backup for rollback.
      https://github.com/Eden-Sun/agents-manager/releases/tag/v0.5.0

      Linux requires glibc 2.34 or newer.
      Start the daemon:
        agents-managerd serve            # or: brew services start agents-manager
      Then open http://127.0.0.1:7788
      Config and data live in ~/.config/agents-manager/.
    EOS
  end

  test do
    assert_match %r{\Aagents-managerd-go go\S+ [0-9a-f]{40}\z}, shell_output("#{bin}/agents-managerd --version").strip
  end
end
