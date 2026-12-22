class Aob < Formula
  desc "aob: the front door (sets up, checks, restarts, updates and removes aob) and every program it installs"
  homepage "https://aob.sh"
  version "0.2.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.6/aob-aarch64-apple-darwin.tar.xz"
      sha256 "e96e04bd88e77898dd3d7c7ffec80667e4bf2be151fcd75f9de6c26984f8fcee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.6/aob-x86_64-apple-darwin.tar.xz"
      sha256 "d2c773da57ab21e0e1495c2dd550fef89304bdafae982da75c05de4cf14dc710"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.6/aob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d255bd93a26e1eefe8f69c1e7320642509992888df4778c0260596172b54548f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.6/aob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "63a8f262d45f3e090d70b4627c14a91f2821eb700f63d9197fc265b7af46b42e"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "aob", "aob-collector", "aob-emit", "aob-mcp-proxy", "aob-wrap"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "aob", "aob-collector", "aob-emit", "aob-mcp-proxy", "aob-wrap"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "aob", "aob-collector", "aob-emit", "aob-mcp-proxy", "aob-wrap"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "aob", "aob-collector", "aob-emit", "aob-mcp-proxy", "aob-wrap"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
