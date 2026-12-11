class Lerta < Formula
  desc "Statically typed language that compiles to native code through LLVM"
  homepage "https://lerta.org/"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  release = "https://github.com/lerta-lang/lerta/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{release}/lerta-#{version}-macos-arm64.tar.gz"
      sha256 "d0afed08cb4b964344078c449fa980d5a1b8aff8b2f4b0dd29941151d33db84c"
    end
    on_intel do
      url "#{release}/lerta-#{version}-macos-amd64.tar.gz"
      sha256 "bd3dbc97839ff890279bdbb8a46bf520663eb0e42a53506dc0bb48803ece114f"
    end
  end

  on_linux do
    on_arm do
      url "#{release}/lerta-#{version}-linux-arm64.tar.gz"
      sha256 "6e3d3ffa5ec5af3a8868fc5ef8ed63e0fb3ecf1afae86bfc7b6b061e5d385303"
    end
    on_intel do
      url "#{release}/lerta-#{version}-linux-amd64.tar.gz"
      sha256 "6e036b1d8c5ba8a6f7f513f1f3d159b0fd7d172c0cf21c3aa476bbf766c4f946"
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
