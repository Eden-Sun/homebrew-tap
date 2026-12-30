class AgentsManager < Formula
  desc "Web UI for Claude Code, Codex, Grok, Antigravity CLIs and API advisors"
  homepage "https://github.com/Eden-Sun/agents-manager"
  version "0.6.0"
  license "MIT"

  depends_on "herdr"

  on_macos do
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.6.0/agents-managerd-v0.6.0-macos-arm64.tar.gz"
      sha256 "1930490db97a4099fefb0d64800153d8689abd4b8c664344f443bf075741e9ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.6.0/agents-managerd-v0.6.0-linux-x86_64.tar.gz"
      sha256 "eea2478c5e86969af6f4eb762919876a950b9938bd8c2dbc6ba000a83f0cf90a"
    end
    on_arm do
      url "https://github.com/Eden-Sun/agents-manager/releases/download/v0.6.0/agents-managerd-v0.6.0-linux-arm64.tar.gz"
      sha256 "75e9c67d840b0182d9c45c48f166fc59afc83929bd36a7075cd6b094a32929a3"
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
      Upgrade directly to 0.6.0. Keep the automatic backup for rollback.
      https://github.com/Eden-Sun/agents-manager/releases/tag/v0.6.0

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
