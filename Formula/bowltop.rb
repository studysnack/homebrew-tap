class Bowltop < Formula
  desc "Terminal aquarium where your running programs swim as fish"
  homepage "https://github.com/studysnack/bowltop"
  url "https://github.com/studysnack/bowltop/releases/download/v0.1.1/bowltop-0.1.1.tar.gz"
  sha256 "476e3bd1c0e503bc47b2d0a9bc625f893a90fd58ec4b0e0b6ea96ddb0858e748"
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
