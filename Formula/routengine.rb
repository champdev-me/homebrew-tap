class Routengine < Formula
  desc "Choose which network adapter each app uses (command-line version)"
  homepage "https://routengine.net"
  license "PolyForm-Noncommercial-1.0.0"

  livecheck do
    url "https://routengine.net/changelog.txt"
    regex(/^##\s+v?(\d+(?:\.\d+)+)/i)
  end

  # One universal macOS build serves both Apple Silicon and Intel.
  on_macos do
    on_arm do
      url "https://routengine.net/download/routengine-1.2.4-mac.tar.gz"
      sha256 "c3338bb910745bea41b387f7f6a93ea7ff35c0b3ee502d2ca56626f1bf311643"
    end
    on_intel do
      url "https://routengine.net/download/routengine-1.2.4-mac.tar.gz"
      sha256 "c3338bb910745bea41b387f7f6a93ea7ff35c0b3ee502d2ca56626f1bf311643"
    end
  end

  on_linux do
    on_arm do
      url "https://routengine.net/download/routengine-1.2.4-linux-arm64.tar.gz"
      version "1.2.4" # from linux-arm64 in the name Homebrew would guess "64"
      sha256 "47d8104c22da4cda692805ae7ba8ebc5b13dd718060babc2a661d55d212c6771"
    end
    on_intel do
      url "https://routengine.net/download/routengine-1.2.4-linux-amd64.tar.gz"
      version "1.2.4" # from linux-amd64 in the name Homebrew would guess "64"
      sha256 "c4ecacbc4fee6aef126f0d6b564641610091de690aeef3cdf9067ad89c99eab7"
    end
  end

  def install
    bin.install "routengine"
  end

  def caveats
    <<~EOS
      Routing needs root to create its virtual adapter:
        sudo #{opt_bin}/routengine run
      Rules go in config.json (as root on Linux: /etc/routengine; otherwise your config folder).
      Free for any use, work included, on any number of apps. No key needed.
      Docs: https://routengine.net
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/routengine version")
  end
end
