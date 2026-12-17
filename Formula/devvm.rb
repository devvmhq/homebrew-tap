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
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.1/devvm-0.2.1-darwin-arm64.tar.gz"
      sha256 "187813d68499ffc8fd52744eb360c960fccfdae9d804588db491c2030db5b9eb"
    end
    on_intel do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.1/devvm-0.2.1-darwin-amd64.tar.gz"
      sha256 "d69dd7f55b899d9a384d77614a4b04fe5313be97939f0b8b8f865339f167b957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.1/devvm-0.2.1-linux-arm64.tar.gz"
      sha256 "add79f76485f990f5a03060dde8c41357aa148a7dd346170555d62da14dc6d88"
    end
    on_intel do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.1/devvm-0.2.1-linux-amd64.tar.gz"
      sha256 "f97497a089ffae9a19a1e8e3a5c25292fa46d45f3cdef14b03638f3cdcb389f2"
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
