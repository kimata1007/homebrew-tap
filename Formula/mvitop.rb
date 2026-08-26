class Mvitop < Formula
  desc "Fast native terminal system monitor for Apple Silicon Macs"
  homepage "https://github.com/kimata1007/mvitop"
  url "https://github.com/kimata1007/mvitop/releases/download/v0.2.0/mvitop-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "e694bcf5c45dbc053e0a9822640da2e42c7c6099e8d122a02413236ef8d4a446"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "mvitop"
  end

  test do
    assert_match "mvitop #{version}", shell_output("#{bin}/mvitop --version")
  end
end
