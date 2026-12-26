class Bowltop < Formula
  desc "Terminal aquarium where your running programs swim as fish"
  homepage "https://github.com/studysnack/bowltop"
  url "https://github.com/studysnack/bowltop/releases/download/v0.1.5/bowltop-0.1.5.tar.gz"
  sha256 "2aac9c8b222231eb92081e0f603d1d0ad64a12ab9a4499a6a506dc208ed07b4a"
  license "MIT"

  depends_on "python@3.15"

  def install
    libexec.install "bowltop.py", "src"
    (bin/"bowltop").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("python@3.15")}/python3.15" "#{opt_libexec}/bowltop.py" "$@"
    SH
    bin.install_symlink "bowltop" => "bowl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bowl --version")
    assert_match "bowltop", shell_output("#{bin}/bowltop --demo --photo --lang en")
  end
end
