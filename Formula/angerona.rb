class Angerona < Formula
  desc "Keeps your emails, home path, login and machine name out of what you push"
  homepage "https://beauti.foo/projects/angerona"
  version "0.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/beautifoo/angerona/releases/download/v0.1.0/angerona-aarch64-apple-darwin.tar.xz"
    sha256 "4308ebe2bc7d6466153c18b2ee8d702b0b35ea5ac979723b8309a49fd3751d25"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/beautifoo/angerona/releases/download/v0.1.0/angerona-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0f69e9305584759beb48d1ebeab261183a4d5b6bb63c5dad19b03bcef4434ae7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beautifoo/angerona/releases/download/v0.1.0/angerona-x86_64-unknown-linux-musl.tar.xz"
      sha256 "8bbfb87b3bc92e11e78c59ef776d2c995401967a31fe0b374d923b64822abd34"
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
