class CcBoot < Formula
  desc "One-command bootstrap for AI coding CLI tools"
  homepage "https://github.com/wh000wh000/cc-boot"
  url "https://registry.npmjs.org/@haibane/cc-boot/-/cc-boot-0.1.0.tgz"
  sha256 "b822151cac58fa756612e3669de08be61a50a459e83743862f9667806a147577"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "cc-boot", shell_output("#{bin}/cc-boot --version 2>&1", 0)
  end
end
