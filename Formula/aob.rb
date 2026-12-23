class Aob < Formula
  desc "aob: the front door (sets up, checks, restarts, updates and removes aob) and every program it installs"
  homepage "https://aob.sh"
  version "0.2.12"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.12/aob-aarch64-apple-darwin.tar.xz"
      sha256 "1571f4d6608984bfca6649d5a18f0895e725b82f4deac4f986d38a7ee53df72b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.12/aob-x86_64-apple-darwin.tar.xz"
      sha256 "85361df41f2658513847672d9ce4854b5b365adb69f35099a99a1fdc6c69b316"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.12/aob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a06c87067750deeb5c5ec661f6c2caad2901bc47f453c5b7a415929cd9be4c77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.12/aob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0aaf80cca652bc0c8c6d0c485a118fe2eaad26ed7ac1e5908611cb9eb8725f01"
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
