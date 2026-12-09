class Transferable < Formula
  desc "Upload files and create transfers on Transferable from the terminal"
  homepage "https://transferable.io"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/transferable-io/cli/releases/download/v0.3.0/transferable-darwin-arm64.tar.gz"
      sha256 "599ab5d17f0ac9dc4d91cc2155fb09c9dea38eefb6962287ee08c2f92e9f8464"
    end
    on_intel do
      url "https://github.com/transferable-io/cli/releases/download/v0.3.0/transferable-darwin-x64.tar.gz"
      sha256 "3af60a8abf1031148c772313ff4311da0723bc21ebdbd5cdaee20bd9e7e22412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/transferable-io/cli/releases/download/v0.3.0/transferable-linux-arm64.tar.gz"
      sha256 "a050b7ed5f0b9e9f12e19dc06bc7078700887874501bc0f727df852e73810123"
    end
    on_intel do
      url "https://github.com/transferable-io/cli/releases/download/v0.3.0/transferable-linux-x64.tar.gz"
      sha256 "9bb984f03ba8d816e7f8a85d5bc4d5d97bf951c9f4203039758f10f4b8027467"
    end
  end

  def install
    bin.install "transferable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/transferable --version")
  end
end
