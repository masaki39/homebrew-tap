class Mirr < Formula
  desc "Mirror a directory to an exFAT drive with rsync and a dated trash"
  homepage "https://github.com/masaki39/mirr"
  url "https://github.com/masaki39/mirr/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "be5e9714ced0bc7a2e5a6426a669ae1fd844b6e644f138f87b80e2b702bbaae4"
  license "MIT"
  depends_on :macos
  depends_on "rsync"

  def install
    inreplace "bin/mirr", /^_rsync_default=rsync$/, "_rsync_default=#{formula_opt_bin("rsync")}/rsync"
    bin.install "bin/mirr"
  end

  test do
    assert_match "mirr #{version}", shell_output("#{bin}/mirr --version")
    (testpath/"src/a.txt").write "a"
    (testpath/"base").mkpath
    system bin/"mirr", testpath/"src", testpath/"base"
    assert_equal "a", (testpath/"base/src/a.txt").read
  end
end
