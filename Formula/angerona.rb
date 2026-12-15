class Angerona < Formula
  desc "Keeps your emails, home path, login and machine name out of what you push"
  homepage "https://beauti.foo/projects/angerona"
  version "0.1.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/beautifoo/angerona/releases/download/v0.1.1/angerona-aarch64-apple-darwin.tar.xz"
    sha256 "ba6f4ad8cf886ba5e58829732c20e6df130a77762e7b0df1e8517b55c1d1f252"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/beautifoo/angerona/releases/download/v0.1.1/angerona-aarch64-unknown-linux-musl.tar.xz"
      sha256 "acb394d4c7e4f171379041556f6d797a438b42617f97b9870c8fd1a976315376"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beautifoo/angerona/releases/download/v0.1.1/angerona-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e3ffac6b2c915c7b7696bb579e75440d32e1f9d98564b94c64174949be2b4cbf"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "angerona"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "angerona"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "angerona"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/angerona --version")
  end
end
