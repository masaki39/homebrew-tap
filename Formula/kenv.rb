class Kenv < Formula
  desc "Keep secrets in a dedicated, auto-locking macOS keychain and pass them per command"
  homepage "https://github.com/masaki39/kenv"
  url "https://github.com/masaki39/kenv/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "7db0ee023c09ab641f6b84dcc73e50d47501a860e0de3a09054c1d9d4605c988"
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
