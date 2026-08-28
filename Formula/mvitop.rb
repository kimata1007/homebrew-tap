class Mvitop < Formula
  desc "Fast native terminal system monitor for Apple Silicon Macs"
  homepage "https://github.com/kimata1007/mvitop"
  url "https://github.com/kimata1007/mvitop/releases/download/v0.3.0/mvitop-v0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "acd7a787d74d28afd2bc17b8bcf5f73eb4d34092bf2ebe0170c4e539a2537164"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "mvitop"
  end

  test do
    assert_match "mvitop #{version}", shell_output("#{bin}/mvitop --version")
  end
end
