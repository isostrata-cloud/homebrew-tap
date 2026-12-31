# For our own Homebrew source, so that `brew install isostrata-cloud/tap/iso` works. iso/build.sh puts in the version and the sums.
class Iso < Formula
  desc "Command-line interface for Isostrata apps and databases"
  homepage "https://isostrata.com"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://isostrata.com/get/iso-0.1.1-macos-arm64.tar.gz"
      sha256 "29b6484b6eaba92eae367ad3ab9be690af3fb05fe26f10466c37cac3ff9e16bb"
    end
    on_intel do
      url "https://isostrata.com/get/iso-0.1.1-macos-amd64.tar.gz"
      sha256 "7c539a1768f64fd4c5809cf7d4c4dddc20f8ad8e8dacce0a6cf2dac3f2058c20"
    end
  end

  on_linux do
    on_arm do
      url "https://isostrata.com/get/iso-0.1.1-linux-arm64.tar.gz"
      sha256 "065fd426145422f2ef5d7a459f816226ea619f65e2d1a5079a331598306468c2"
    end
    on_intel do
      url "https://isostrata.com/get/iso-0.1.1-linux-amd64.tar.gz"
      sha256 "1fb18163597db3500b0481b2141fccc0b70276ebb0d0bc81cfed0764682865c7"
    end
  end

  def install
    bin.install "iso"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iso --version")
  end
end
