class Kenv < Formula
  desc "Keep secrets in a dedicated, auto-locking macOS keychain and pass them per command"
  homepage "https://github.com/masaki39/kenv"
  url "https://github.com/masaki39/kenv/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "82f61d7d4abd975edb73e1d102b2522ca236a0fa8d43195aa4f0584f01b50fb7"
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
