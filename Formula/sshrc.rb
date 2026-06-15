class Sshrc < Formula
  desc "Bring your .bashrc, .vimrc, etc. with you when you SSH"
  homepage "https://github.com/Vladekk/sshrc"
  # No tagged releases upstream; pin to a specific master commit.
  url "https://github.com/Vladekk/sshrc/archive/46b92e29a11cfa867fcf0ecf7ac3b2a9374f87ce.tar.gz"
  version "0.0.1-46b92e2"
  sha256 "a64221829eed48b7a4992fdaca373d8c3e6c99b7e64830571d27fed47b201b1f"
  license "MIT"
  head "https://github.com/Vladekk/sshrc.git", branch: "master"

  # sshrc shells out to openssl locally to encode the bundled dotfiles.
  depends_on "openssl@3"

  def install
    bin.install "sshrc"
    bin.install "moshrc"
  end

  test do
    # With no ~/.sshrc present, sshrc falls back to invoking plain ssh, which
    # prints its usage and exits non-zero. That confirms the script is wired up.
    output = shell_output("#{bin}/sshrc 2>&1", 1)
    assert_match(/usage|ssh/i, output)

    assert_match "moshrc", File.read(bin/"moshrc")
  end
end
