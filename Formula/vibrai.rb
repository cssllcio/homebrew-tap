class Vibrai < Formula
  desc "CLI + MCP server for Ableton Live"
  homepage "https://vibrai.io"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.vibrai.io/v1.7.5/vibrai-1.7.5-osx-arm64-cli.tar.gz"
      sha256 "e73e6f413d9c90ae52297fc7a38a5882fc07ed1668beee00941e09266040ee91"
    end
    on_intel do
      url "https://downloads.vibrai.io/v1.7.5/vibrai-1.7.5-osx-x64-cli.tar.gz"
      sha256 "6a3f08ceea87d683b044e787ce09c9ded4cab99560b4cf1d08dc1da84936fb8d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"vibrai"
  end

  def caveats
    <<~CAVEATS
      Vibrai's MCP server for Claude Desktop lives at:
        #{opt_libexec}/Vibrai.Mcp

      To wire up Ableton Live (Max for Live device, Remote Script):
        vibrai install all

      This install is managed by Homebrew — use `brew upgrade vibrai` to
      update, not `vibrai update` (which refuses on a Homebrew-managed
      install).

      If you previously used the standalone installer, remove it first:
        vibrai uninstall
      It symlinks into /usr/local/bin, which the default macOS PATH searches
      BEFORE /opt/homebrew/bin — so `vibrai` would keep running the old copy
      and `brew upgrade` would silently update one you never execute (#519).
      `vibrai --version` warns when it detects this.
    CAVEATS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vibrai --version")
  end
end
