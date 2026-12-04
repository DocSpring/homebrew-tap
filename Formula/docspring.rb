class Docspring < Formula
  desc "DocSpring's command-line interface: fill PDF and Word templates, generate PDFs and manage templates from your terminal, scripts and CI"
  homepage "https://docspring.com/docs/cli/"
  version "1.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.2.0/docspring-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6f72673e2babe4417f6937170e8b5ab66ab584cfe81bef61676665a089e1e637"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.2.0/docspring-cli-x86_64-apple-darwin.tar.xz"
      sha256 "c11d872352f8511083b42c5197fa621aee417e88e43f86815e31205823f2d234"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.2.0/docspring-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7f0bd839f641142cd3e13f9f21c0a8eab4027a52b95f296ab53a1bd6d47eb8a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.2.0/docspring-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "c6161657f006f882768b3121c4d515c51e4e0cb0715b5c417d1b7ac275d9ba2d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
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
      bin.install "docspring"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "docspring"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "docspring"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "docspring"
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
