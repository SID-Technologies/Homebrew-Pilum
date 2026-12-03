class Pilum < Formula
  desc "Multi-cloud deployment CLI - define once, deploy anywhere"
  homepage "https://github.com/SID-Technologies/pilum"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.13.0/pilum_v0.13.0_darwin_arm64.tar.gz"
      sha256 "602c2231bf32530ab9c2f6920bbace4de8ac3d098fdf37e749d625b9236ffb25"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.13.0/pilum_v0.13.0_darwin_amd64.tar.gz"
      sha256 "08cd8c8ac3b1c6743b4a26edfd754670fca5faf7cbec761dc9c0754acce3d554"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.13.0/pilum_v0.13.0_linux_arm64.tar.gz"
      sha256 "3fbcc9f5deb6d88ffcf3f3d2f407111040c10ba0523581e75974f3da90826f56"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.13.0/pilum_v0.13.0_linux_amd64.tar.gz"
      sha256 "39b9d5a2c38a97e6f14df9979e42501cb9810e20e2c1448f573405b12dc5432a"
    end
  end

  def install
    bin.install "pilum"
  end

  test do
    system "#{bin}/pilum", "--version"
  end
end
