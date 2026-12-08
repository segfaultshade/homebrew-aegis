class AegisEngine < Formula
  desc "IaC security scanner with 1155 rules"
  homepage "https://github.com/segfaultshade/aegis-engine"
  version "2.7.1"
  license "MIT"
  on_macos do
    on_intel do
      url "https://github.com/segfaultshade/aegis-engine/releases/download/v2.7.1/aegis-darwin-amd64"
      sha256 "b5e95ced8bd8f56f634c63ae5dbf73c6eabaacf5c776b3949d37f614c749f71a"
    end
    on_arm do
      url "https://github.com/segfaultshade/aegis-engine/releases/download/v2.7.1/aegis-darwin-arm64"
      sha256 "7e57e361519eb1f6ac7c452c26b7455dfe2699d25ef11f04e33512d6d803d4fb"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/segfaultshade/aegis-engine/releases/download/v2.7.1/aegis-linux-amd64"
      sha256 "dcf3d6e71f25b61802d959f70717f0a60028cf0865346377eb83a93b3128d9d7"
    end
    on_arm do
      url "https://github.com/segfaultshade/aegis-engine/releases/download/v2.7.1/aegis-linux-arm64"
      sha256 "7d4526551fdcc7d91bca4f3fa3dbea5b32b7f976b8a906b0258ed6b1cac00527"
    end
  end
  def install
    bin.install Dir["aegis-*"].first => "aegis"
  end
  test do
    assert_match "2.7.1", shell_output("#{bin}/aegis --version")
  end
end
