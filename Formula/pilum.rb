class Pilum < Formula
  desc "Multi-cloud deployment CLI - define once, deploy anywhere"
  homepage "https://github.com/SID-Technologies/pilum"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.0/pilum_v0.16.0_darwin_arm64.tar.gz"
      sha256 "97de55679ae83aba48113a38ac057fd84056ff9b0b0d9fb44c3a549307e6b5d3"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.0/pilum_v0.16.0_darwin_amd64.tar.gz"
      sha256 "3bb0e7acb8a53a884cef51168e3fb7bd53087b8cdde8fb7c1d4b4ad43c19d5d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.0/pilum_v0.16.0_linux_arm64.tar.gz"
      sha256 "ae8c8fcce75c21b5b1cf1f4bc0604ff4074f976ad513005af9abb215ce223c0e"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.0/pilum_v0.16.0_linux_amd64.tar.gz"
      sha256 "cca52ee3bb791183b0ab87f15dfb2d83ebb84760f2253b3f09171dc6c84f35af"
    end
  end

  def install
    bin.install "pilum"
  end

  test do
    system "#{bin}/pilum", "--version"
  end
end
