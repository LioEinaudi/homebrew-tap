class Sitrepd < Formula
  desc "Local-only, agent self-reported project task map and execution canvas"
  homepage "https://github.com/LioEinaudi/Sitrepd"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "244e9d54c503f2d31e509003876ff92d05600041082f0a816c7c33ca3ba37953"
    end

    on_intel do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "828afe79919e1632200d03a4b4b178f0c6415b8a6f3e915fcc4fe372b8b9cbeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1eb3d2362448fac8d419a67b9dd5232ea4ee9c5daffc119723c2b8bfa6f6fc30"
    end

    on_intel do
      url "https://github.com/LioEinaudi/Sitrepd/releases/download/v#{version}/sitrepd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ff9628b68a3af0e40321ae5efad4248a5aa259fccbea547cf374f6a7e1b96ba"
    end
  end

  def install
    bin.install "sitrepd"
  end

  test do
    assert_match "sitrepd [serve]", shell_output("#{bin}/sitrepd --help")
  end
end
