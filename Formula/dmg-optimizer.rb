class DmgOptimizer < Formula
  desc "Optimize macOS disk images with a standalone command-line tool"
  homepage "https://github.com/RightFS/DMGOptimizer"
  url "https://github.com/RightFS/DMGOptimizer/releases/download/v0.1.0/dmg-optimizer-0.1.0-cli-macOS-universal.zip"
  sha256 "6ddbcf21491e696cd3d9e2d2b19d38d0c4de58e28d8c788f88ebc48aad66d770"
  license "MIT"

  depends_on :macos
  on_macos do
    depends_on macos: :ventura
  end

  def install
    bin.install "dmg-optimizer"
    doc.install "LICENSE", "ThirdPartyNotices"
  end

  test do
    # DiskImages operations are tested separately outside Homebrew's test sandbox.
    assert_match "Usage: dmg-optimizer", shell_output("#{bin}/dmg-optimizer --help")
    assert_match "Input does not exist", shell_output("#{bin}/dmg-optimizer missing.dmg output.dmg 2>&1", 1)
    refute_path_exists testpath/"output.dmg"
  end
end
