# The formulas for the devvmhq/homebrew-tap repo: devvm, a release's, and devvm-rc, the newest
# prerelease's or release's. scripts/release.sh fills in @CLASS@ and @CONFLICTS@ for each formula, and
# each platform's @URL_<OS>_<ARCH>@ and @SHA256_<OS>_<ARCH>@ from the release's SHA256SUMS, and writes the
# result to dist/devvm.rb or dist/devvm-rc.rb. It installs the release's binary, which SHA256SUMS.minisig
# signs. Homebrew reads the version from the URLs (devvm-<version>-<os>-<arch>.tar.gz).
class Devvm < Formula
  desc "Isolated Lima VM per project folder, with shared read-only toolchains"
  homepage "https://github.com/devvmhq/devvm"
  license "MIT"

  depends_on "lima"

  on_macos do
    on_arm do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.3/devvm-0.2.3-darwin-arm64.tar.gz"
      sha256 "46e996fba58a4a0afba4a71469f6be25186af1254557e3f40ad9ce677512717a"
    end
    on_intel do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.3/devvm-0.2.3-darwin-amd64.tar.gz"
      sha256 "2b79181485792bc77d36e517e788e3cb4a987686b01d77ebe29e20b1fec8f341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.3/devvm-0.2.3-linux-arm64.tar.gz"
      sha256 "52f568e2cc9efac2c7cda207a0c6822e550102a41630ef02b71b1a4d6f7d75db"
    end
    on_intel do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.3/devvm-0.2.3-linux-amd64.tar.gz"
      sha256 "a080351ac6afe8264b6dc25ae313f8596af9035fbf7847156e7877d91ae9f38d"
    end
  end

  conflicts_with "devvmhq/tap/devvm-rc", because: "both install the devvm binary"

  def install
    bin.install "devvm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/devvm --version").strip
  end
end
