class Kenv < Formula
  desc "Keep secrets in a dedicated, auto-locking macOS keychain and pass them per command"
  homepage "https://github.com/masaki39/kenv"
  url "https://github.com/masaki39/kenv/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "319c6587b88b9548ab85dafe751d47699484ee63833e7b03b3b075d42e940842"
  license "MIT"
  depends_on :macos

  def install
    bin.install "bin/kenv"
    zsh_completion.install "completions/_kenv"
  end

  test do
    assert_match "kenv #{version}", shell_output("#{bin}/kenv version")
    assert_match "usage", shell_output("#{bin}/kenv 2>&1", 2)
  end
end
