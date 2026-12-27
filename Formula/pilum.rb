class Pilum < Formula
  desc "Multi-cloud deployment CLI - define once, deploy anywhere"
  homepage "https://github.com/SID-Technologies/pilum"
  version "0.16.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.2/pilum_v0.16.2_darwin_arm64.tar.gz"
      sha256 "6c55b6983e8c9666fd78c20ddcef248423c6e0998fe02dab8c1615c413ea5d82"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.2/pilum_v0.16.2_darwin_amd64.tar.gz"
      sha256 "a05fba1a2e2f9370a7f4b8caaf162c1f8b902814c404a8fec47dda7adfa8c982"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.2/pilum_v0.16.2_linux_arm64.tar.gz"
      sha256 "640cd624f33bd6204f39af3aec3d743c624edb2cb6ecb7cb9ff6b1aa03d71dff"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.16.2/pilum_v0.16.2_linux_amd64.tar.gz"
      sha256 "1a1a29722277f11f84a05c109adad5bf778b3fd563ace82e3f99f7070f94c631"
    end
  end

  def install
    bin.install "pilum"
  end

  test do
    system "#{bin}/pilum", "--version"
  end
end
