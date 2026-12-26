class Aob < Formula
  desc "aob: the front door (sets up, checks, restarts, updates and removes aob) and every program it installs"
  homepage "https://aob.sh"
  version "0.2.15"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.15/aob-aarch64-apple-darwin.tar.xz"
      sha256 "605b57b32449924e81666ddacb433c94d77866417fb87f01b8152d3604873fbc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.15/aob-x86_64-apple-darwin.tar.xz"
      sha256 "b47079ae0eadd66ae545b664b0f9e2ab0946a7b00a65a95dfa7df0b4f682f579"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.15/aob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "63023d5384a35fbcda4b3db88629eefc11f110dd1502cef8c3e62e7b4148da0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AgentObservabilityDev/homebrew-aob/releases/download/v0.2.15/aob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2eecbf1f4083a97c3ae84037e5af109ff83f0d72f5c9e35a9c185771377f3828"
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
