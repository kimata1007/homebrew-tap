class Mvitop < Formula
  desc "Fast native terminal system monitor for Apple Silicon Macs"
  homepage "https://github.com/kimata1007/mvitop"
  url "https://github.com/kimata1007/mvitop/releases/download/v0.4.0/mvitop-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "87d2675f0a62adec3a739c1936c0e1238f03d33cf4b96a033c52c3652ac50342"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "mvitop"
  end

  test do
    assert_match "mvitop #{version}", shell_output("#{bin}/mvitop --version")
  end
end
