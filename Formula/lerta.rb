class Lerta < Formula
  desc "Statically typed language that compiles to native code through LLVM"
  homepage "https://lerta.org/"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  release = "https://github.com/lerta-lang/lerta/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{release}/lerta-#{version}-macos-arm64.tar.gz"
      sha256 "fb830b4e67c4a98fe4d31bd3804911d97238dc6a0cf050755c98cb91c19b9fa6"
    end
    on_intel do
      url "#{release}/lerta-#{version}-macos-amd64.tar.gz"
      sha256 "d1aefd555b99e8fdd3d85f313550e8590c4b9120319365c8831d6471d79ac79e"
    end
  end

  on_linux do
    on_arm do
      url "#{release}/lerta-#{version}-linux-arm64.tar.gz"
      sha256 "5b4479902f854ab07648ed3ff246864cea4d5f6090386405e299da7d0318eefd"
    end
    on_intel do
      url "#{release}/lerta-#{version}-linux-amd64.tar.gz"
      sha256 "748e791272c8afb8395058307d6205924c93e32e8b064b6bef415b1f07ca51c5"
    end
  end

  def install
    bin.install "lerta"
  end

  def caveats
    on_linux do
      <<~EOS
        lerta builds programs with clang (LLVM 15 or newer), GNU ld and the
        C library's development files: install them with the system's packages.
      EOS
    end
  end

  test do
    (testpath/"hello.lerta").write "print 'hello, world'\n"
    assert_equal "hello, world\n", shell_output("#{bin}/lerta run hello.lerta")
  end
end
