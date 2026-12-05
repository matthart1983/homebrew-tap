class Syswatch < Formula
  desc "Single-host system diagnostics TUI — sibling to netwatch"
  homepage "https://github.com/matthart1983/syswatch"
  version "0.14.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.7/syswatch-macos-aarch64.tar.gz"
      sha256 "1176ed5475ac6bd4b8dd19b30d6f4787cd07f806966656cfaa1d3511d647f361"

      def install
        bin.install "syswatch-macos-aarch64" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.7/syswatch-macos-x86_64.tar.gz"
      sha256 "8d096b6c7faeba1c76dd24cadb58f5b0919e8846438738654049c8e72c3840e3"

      def install
        bin.install "syswatch-macos-x86_64" => "syswatch"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.7/syswatch-linux-aarch64-static.tar.gz"
      sha256 "98f3b090d8b51f72394f8a75630da7a0529d8013ce3cfa27f14220c0b7a0a631"

      def install
        bin.install "syswatch-linux-aarch64-static" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.7/syswatch-linux-x86_64-static.tar.gz"
      sha256 "8e85f2c68b61941bd820309662463bb5c2d6c01efcb5f4be665564db6e253291"

      def install
        bin.install "syswatch-linux-x86_64-static" => "syswatch"
      end
    end
  end

  test do
    assert_match "syswatch", shell_output("#{bin}/syswatch --help 2>&1")
  end
end
