class Angerona < Formula
  desc "Keeps your emails, home path, login and machine name out of what you push"
  homepage "https://beauti.foo/projects/angerona"
  version "0.1.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/beautifoo/angerona/releases/download/v0.1.2/angerona-aarch64-apple-darwin.tar.xz"
    sha256 "87d9ed36164fe7a606d991b6bbd424cd7f1e9e910b044aff1db999390a7f6162"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/beautifoo/angerona/releases/download/v0.1.2/angerona-aarch64-unknown-linux-musl.tar.xz"
      sha256 "586003bd9b1ab0fef197b25c75ea6623f21ac3a8e2ab6f1026620a71e7331a12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beautifoo/angerona/releases/download/v0.1.2/angerona-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b73fdf6474a24b87b9117690515ec94e06bfaf0a3308f71e50af4d4db80065e8"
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
