class Pilum < Formula
  desc "Multi-cloud deployment CLI - define once, deploy anywhere"
  homepage "https://github.com/SID-Technologies/pilum"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.1/pilum_v0.12.1_darwin_arm64.tar.gz"
      sha256 "ee09ad1cd2b28aee6933d7ca7bc27f03790f28cce1be8e312d9656e2f8d18a4d"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.1/pilum_v0.12.1_darwin_amd64.tar.gz"
      sha256 "a6d560e6c163b515e1c3f7290ef10d316e3c141efd8aaeda0c227dbdc5ab6295"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.1/pilum_v0.12.1_linux_arm64.tar.gz"
      sha256 "baabd19d275dff0e5ac8355b2c7cfb7a9d6968bbfb4a7cc35444b6be36b233fb"
    else
      url "https://github.com/SID-Technologies/pilum/releases/download/v0.12.1/pilum_v0.12.1_linux_amd64.tar.gz"
      sha256 "2fb97a243b47b8a4229623ea439a511b2cad3ee4418eb641b6c1b06e751a64f1"
    end
  end

  def install
    bin.install "pilum"
  end

  test do
    system "#{bin}/pilum", "--version"
  end
end
