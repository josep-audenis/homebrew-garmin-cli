class Garmincli < Formula
  desc "Unofficial command-line tool for your own Garmin Connect data. Not affiliated with Garmin."
  homepage "https://github.com/josep-audenis/garmin-cli"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/josep-audenis/garmin-cli/releases/download/v0.2.0/garmincli-aarch64-apple-darwin.tar.xz"
      sha256 "a4798dff6dcb038c85ffd7520841e728c573b8791521ba2a55db96ce75ef5cb1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/josep-audenis/garmin-cli/releases/download/v0.2.0/garmincli-x86_64-apple-darwin.tar.xz"
      sha256 "1250e734c7dd0a2dd103a5df311d966eebe3778892c70a49ac3e6b5e365d7230"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/josep-audenis/garmin-cli/releases/download/v0.2.0/garmincli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "67aed252963cc3560652152916574a33778348b031988e732d704eee82da4f44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/josep-audenis/garmin-cli/releases/download/v0.2.0/garmincli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0fd6539f289cf9a0de218108286157398ed0166843f917ecb9a5c58d39f262e9"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "garmin"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "garmin"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "garmin"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "garmin"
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
