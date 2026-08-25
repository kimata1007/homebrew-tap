class Mvitop < Formula
  desc "Fast native terminal system monitor for Apple Silicon Macs"
  homepage "https://github.com/kimata1007/mvitop"
  url "https://github.com/kimata1007/mvitop/releases/download/v0.1.0/mvitop-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "0c15fa60871926c83b5f1d9e23d3f4572a75c38684413bac5fad27caf5a2d387"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "mvitop"
  end

  test do
    assert_match "mvitop #{version}", shell_output("#{bin}/mvitop --version")
  end
end
