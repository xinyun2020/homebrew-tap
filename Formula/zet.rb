class Zet < Formula
  desc "Knowledge system framework CLI — natural language as code"
  homepage "https://github.com/xinyun2020/zet"
  url "https://github.com/xinyun2020/zet/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_UNTIL_FIRST_RELEASE"
  license "MIT"

  bottle :unneeded

  def install
    libexec.install "bin", "core", "hooks", "plugin", "templates"
    bin.install_symlink libexec/"bin/zet"
    bin.install_symlink libexec/"bin/zetcc"
  end

  test do
    assert_predicate bin/"zet", :exist?
    assert_match "zet", shell_output("#{bin}/zet version")
  end
end
