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
    (testpath/"fixture").mkpath
    (testpath/"fixture/hello.txt").write "DMG Optimizer Homebrew test\n"
    system "/usr/bin/hdiutil", "create", "-quiet", "-fs", "HFS+", "-srcfolder", "fixture",
                                "-format", "UDZO", "input.dmg"
    system bin/"dmg-optimizer", "input.dmg", "output.dmg", "--quick", "--jobs", "1"
    system "/usr/bin/hdiutil", "verify", "-quiet", "output.dmg"
    %w[input output].each do |name|
      system "/usr/bin/hdiutil", "convert", "-quiet", "#{name}.dmg", "-format", "UDTO", "-o", "#{name}.cdr"
    end
    system "/usr/bin/cmp", "input.cdr", "output.cdr"
  end
end
