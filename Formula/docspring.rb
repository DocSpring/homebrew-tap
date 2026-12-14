class Docspring < Formula
  desc "DocSpring's command-line interface: fill PDF and Word templates, generate PDFs and manage templates from your terminal, scripts and CI"
  homepage "https://docspring.com/docs/cli/"
  version "1.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.4.0/docspring-cli-aarch64-apple-darwin.tar.xz"
      sha256 "9c00e4c607912071b203b779f31292fda41cff4f97b2cda2e08e6d8a0dcc43da"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.4.0/docspring-cli-x86_64-apple-darwin.tar.xz"
      sha256 "19cacdeaf6b4b435c752bbc4b2f1ba4fe8ca8f0c043b3841494be11b9ab886fd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.4.0/docspring-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "92b43b4a56af92f656ddaf75ed8b4027a7dada1ca5a2adc00dd36a44154f22ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DocSpring/docspring-cli/releases/download/v1.4.0/docspring-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "49b7efad287bdb09627fcd52f51f7aae8c7c82f3af22136e1a136cd23604ea26"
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
