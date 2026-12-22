class Aob < Formula
  desc "aob: the front door (sets up, checks, restarts, updates and removes aob) and every program it installs"
  homepage "https://aob.sh"
  version "0.2.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.9/aob-aarch64-apple-darwin.tar.xz"
      sha256 "6c50cfe3cbb88c33836845d0cc6b73ec567b1195cdb3d832698e402d0d9e9fed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.9/aob-x86_64-apple-darwin.tar.xz"
      sha256 "642451bb7d6512cf45a1542d9dd357e6a89036a96e58d42183b519b95aca1ae5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.9/aob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "91a9c347c893db08334a41e7605c8f86ff6916668c263b1908a5194f3dbabb07"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.9/aob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9182f2ed8fd770be9e74fbf96ef3fa6b455a7c95de64078ad08fdb81bb7c1df"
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
