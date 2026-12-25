class Syswatch < Formula
  desc "Single-host system diagnostics TUI — sibling to netwatch"
  homepage "https://github.com/matthart1983/syswatch"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.15.0/syswatch-macos-aarch64.tar.gz"
      sha256 "3a90dff7e0f11b838e4860323c24b3d0baeda1478fa5bea4a86343f26f2050f5"

      def install
        bin.install "syswatch-macos-aarch64" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.15.0/syswatch-macos-x86_64.tar.gz"
      sha256 "3babcb40bfc4fd3b005a179bf8347d2f2a9a5ad9d51ffbf1e2e4dabfc38dfbd6"

      def install
        bin.install "syswatch-macos-x86_64" => "syswatch"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.15.0/syswatch-linux-aarch64-static.tar.gz"
      sha256 "b5debf92ed8590272ab03e47e2d57338bfa5d5352cf6ac981cb508dbdcda8531"

      def install
        bin.install "syswatch-linux-aarch64-static" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.15.0/syswatch-linux-x86_64-static.tar.gz"
      sha256 "045d023f8cd7659e9cc13f1fade77cc4c2e05c873676237bf2bf739d30ee9670"

      def install
        bin.install "syswatch-linux-x86_64-static" => "syswatch"
      end
    end
  end

  test do
    assert_match "syswatch", shell_output("#{bin}/syswatch --help 2>&1")
  end
end
