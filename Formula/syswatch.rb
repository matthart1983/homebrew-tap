class Syswatch < Formula
  desc "Single-host system diagnostics TUI — sibling to netwatch"
  homepage "https://github.com/matthart1983/syswatch"
  version "0.14.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.6/syswatch-macos-aarch64.tar.gz"
      sha256 "a4787365eb5d737e87f5ff9da46fa7239d5cd8f1468375fc3e3e22462543a14d"

      def install
        bin.install "syswatch-macos-aarch64" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.6/syswatch-macos-x86_64.tar.gz"
      sha256 "a706590d3f124c81203ef9f6633e9f2b0cd112dab0129d7d6746a2380f4e3fca"

      def install
        bin.install "syswatch-macos-x86_64" => "syswatch"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.6/syswatch-linux-aarch64-static.tar.gz"
      sha256 "8ce2489cb1a400d723432c892491b28313c90e75a3ec0e6e671b1b78f8270bfe"

      def install
        bin.install "syswatch-linux-aarch64-static" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.6/syswatch-linux-x86_64-static.tar.gz"
      sha256 "4fd304addaadf2c273e7053cb4e0bdee1c686d0d353247ef5fd7dc71c6b2ef76"

      def install
        bin.install "syswatch-linux-x86_64-static" => "syswatch"
      end
    end
  end

  test do
    assert_match "syswatch", shell_output("#{bin}/syswatch --help 2>&1")
  end
end
