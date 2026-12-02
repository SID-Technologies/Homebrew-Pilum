class Pilum < Formula
  desc "Multi-cloud deployment CLI - define once, deploy anywhere"
  homepage "https://github.com/SID-Technologies/pilum"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.0/pilum_v0.12.0_darwin_arm64.tar.gz"
      sha256 "a6d099af0cdbbf9c3eaae1e59dd8c24c2a31d8304be3f2a260492add66e1137f"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.0/pilum_v0.12.0_darwin_amd64.tar.gz"
      sha256 "9d1664559c7362dbfea46042a61da4fd8e41066ae5d0a092b11718bc1fac0b0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.0/pilum_v0.12.0_linux_arm64.tar.gz"
      sha256 "12bc059f58c89963ad2525940b1a8d44940d4d05b0c2d72214b6ac9fdee20175"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.0/pilum_v0.12.0_linux_amd64.tar.gz"
      sha256 "89b70eb98ed1a413074aebf461872cc62218d426b12baaf2ec54f9700b607a15"
    end
  end

  def install
    bin.install "pilum"
  end

  test do
    system "#{bin}/pilum", "--version"
  end
end
