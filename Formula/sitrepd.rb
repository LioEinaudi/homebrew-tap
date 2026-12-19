class Sitrepd < Formula
  desc "Local-only, agent self-reported project task map and execution canvas"
  homepage "https://github.com/LioEinaudi/Sitrepd"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6d03a14f24221d41b997c93161998ec9a497f0d285789ebefe508e7ed9262212"
    end

    on_intel do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "85807f517369e2f677df8d6ba638898d1971fb9d8459a9efe66d4720276b9547"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14ef0e65a0ef5fbdeb52f6d78e8eb672f4b30313182d350e50e575596eaa8665"
    end

    on_intel do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "029ff64dd9c20fe40a6bc17709db108d3781587359cca65e51ec0ad1b4384899"
    end
  end

  def install
    bin.install "sitrepd"
  end

  test do
    assert_match "sitrepd [serve]", shell_output("#{bin}/sitrepd --help")
  end
end
