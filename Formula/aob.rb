class Aob < Formula
  desc "aob: the front door (sets up, checks, restarts, updates and removes aob) and every program it installs"
  homepage "https://aob.sh"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.1.0/aob-aarch64-apple-darwin.tar.xz"
      sha256 "bcb91839e0f953b8487f4839e2d1b5e8626bcd5012c7ef54c56e8a95532c3c11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.1.0/aob-x86_64-apple-darwin.tar.xz"
      sha256 "b4ff38d55e3f0c53094bcbf5effc238ae6a806dcbd70b0db20b1a491b47e776e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.1.0/aob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8b741c99613080d3255704f2a5da49134d83e0b6f2f9f8cc08eb285e0a3d510d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.1.0/aob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7cbec3159664b2c018ca3a27ff649cb9a06cbab177afa3d8159a9638dd760ac3"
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
