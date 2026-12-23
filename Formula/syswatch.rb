class Syswatch < Formula
  desc "Single-host system diagnostics TUI — sibling to netwatch"
  homepage "https://github.com/matthart1983/syswatch"
  version "0.14.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.8/syswatch-macos-aarch64.tar.gz"
      sha256 "a523fba88a0c998453117d153bf3cad89e9aed5a348d98abf5468292a4a23142"

      def install
        bin.install "syswatch-macos-aarch64" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.8/syswatch-macos-x86_64.tar.gz"
      sha256 "6e32486dff438880f43e20f73bafe6f8f179c6ca9a768e1171b434bfa53020bc"

      def install
        bin.install "syswatch-macos-x86_64" => "syswatch"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.8/syswatch-linux-aarch64-static.tar.gz"
      sha256 "af8b2845546beb3b5077d80492b47ad36bf2822db7bab80e7881b524dceb30f2"

      def install
        bin.install "syswatch-linux-aarch64-static" => "syswatch"
      end
    end
    on_intel do
      url "https://github.com/matthart1983/syswatch/releases/download/v0.14.8/syswatch-linux-x86_64-static.tar.gz"
      sha256 "8a774a901fab3e812a111a895bd1efc3a105d10e0d1734d54acb36bad637f36a"

      def install
        bin.install "syswatch-linux-x86_64-static" => "syswatch"
      end
    end
  end

  test do
    assert_match "syswatch", shell_output("#{bin}/syswatch --help 2>&1")
  end
end
