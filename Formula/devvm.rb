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
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.2/devvm-0.2.2-darwin-arm64.tar.gz"
      sha256 "d162562d98c078803a816112544162f291f972f024ddc81e99c1062977b3a36c"
    end
    on_intel do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.2/devvm-0.2.2-darwin-amd64.tar.gz"
      sha256 "5d35d17250fec877089ab3d5c88927626c7e91471e158657d48ed91bc84b1695"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.2/devvm-0.2.2-linux-arm64.tar.gz"
      sha256 "0d4ba6b40e7c5dbe6c1e0bb9028d6fe19a445f8c3801de38aa39c342f2f83261"
    end
    on_intel do
      url "https://github.com/devvmhq/devvm/releases/download/v0.2.2/devvm-0.2.2-linux-amd64.tar.gz"
      sha256 "6a8a859ef8b093d95792b6459cadfe29cc451a00e22f36f2ad5aba70e613c7db"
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
