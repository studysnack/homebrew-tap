class Bowltop < Formula
  desc "Terminal aquarium where your running programs swim as fish"
  homepage "https://github.com/studysnack/bowltop"
  url "https://github.com/studysnack/bowltop/releases/download/v0.1.4/bowltop-0.1.4.tar.gz"
  sha256 "52d7428e7a6d28178d429abee6b32f1a9791956697955509ec4a614ffca8f435"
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
