class Lerta < Formula
  desc "Statically typed language that compiles to native code through LLVM"
  homepage "https://lerta.org/"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  release = "https://github.com/lerta-lang/lerta/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{release}/lerta-#{version}-macos-arm64.tar.gz"
      sha256 "eed1028676c57be109e83dd2282257e34a5c6b6b1e7f1e0186274f39c356fd2a"
    end
    on_intel do
      url "#{release}/lerta-#{version}-macos-amd64.tar.gz"
      sha256 "220b1db6278b5e574b79f2793686f8d119e1c2b2ca1df87571aa6d5aea894108"
    end
  end

  on_linux do
    on_arm do
      url "#{release}/lerta-#{version}-linux-arm64.tar.gz"
      sha256 "a824a21e32b39c53f98e3cb82466b6e60187dd54b391fcb49afe8ef7fbc88f00"
    end
    on_intel do
      url "#{release}/lerta-#{version}-linux-amd64.tar.gz"
      sha256 "84ad259c84207336b16b7b32fc90b5372b90eca8b779e52266699ffd9518fcd1"
    end
  end

  def install
    prefix.install "bin", "lib"
  end

  def caveats
    on_linux do
      <<~EOS
        lerta builds programs with its own LLVM, and needs the C library's
        development files: install them with the system's packages.
      EOS
    end
  end

  test do
    (testpath/"hello.lerta").write "print 'hello, world'\n"
    assert_equal "hello, world\n", shell_output("#{bin}/lerta run hello.lerta")
  end
end
