# For our own Homebrew source, so that `brew install isostrata-cloud/tap/iso` works. iso/build.sh puts in the version and the sums.
class Iso < Formula
  desc "Command-line interface for Isostrata apps and databases"
  homepage "https://isostrata.com"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://isostrata.com/get/iso-0.1.0-macos-arm64.tar.gz"
      sha256 "154751ba921cc87f0b549b184ab1c74b6a0966924ebdfbc75fd741052c80a0e4"
    end
    on_intel do
      url "https://isostrata.com/get/iso-0.1.0-macos-amd64.tar.gz"
      sha256 "6d4993c2050194495daddded58deb9d01af1bfd82885dd0ad45ba473eb0257f8"
    end
  end

  on_linux do
    on_arm do
      url "https://isostrata.com/get/iso-0.1.0-linux-arm64.tar.gz"
      sha256 "371c7f12cd44cb63384320b97e4732e6c0dcbe091c2aa2aefe84a8ef8f10c4c1"
    end
    on_intel do
      url "https://isostrata.com/get/iso-0.1.0-linux-amd64.tar.gz"
      sha256 "240110d0f32e32904b08be01422ed86978d2207a31bca9e6f6c576dbe7f685d5"
    end
  end

  def install
    bin.install "iso"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iso --version")
  end
end
