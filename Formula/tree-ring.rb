class TreeRing < Formula
  desc "Local-first memory lifecycle CLI for AI agents"
  homepage "https://terminallylazy.github.io/Tree-Ring-Memory/"
  url "https://github.com/TerminallyLazy/Tree-Ring-Memory/releases/download/v0.15.14/tree-ring-memory-0.15.14-darwin-arm64.tar.gz"
  sha256 "bd8f184fbebe98aae1c2d5528c15fabcc8e9e5d8ce825e819d391d456b949c88"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tree-ring"
    prefix.install "LICENSE"
    prefix.install "README.md"
  end

  test do
    assert_match "tree-ring 0.15.14", shell_output("#{bin}/tree-ring --version")
  end
end
