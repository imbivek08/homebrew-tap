class Dockwatch < Formula
  desc "Terminal dashboard and automation CLI for monitoring Docker containers"
  homepage "https://github.com/imbivek08/dockwatch"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imbivek08/dockwatch/releases/download/v0.1.0/dockwatch_0.1.0_darwin_arm64.tar.gz"
      sha256 "2dba80395c6ccc26ca8acd68deb3fb02f420b0e6754921747f538153d1a55c5f"
    end

    on_intel do
      url "https://github.com/imbivek08/dockwatch/releases/download/v0.1.0/dockwatch_0.1.0_darwin_amd64.tar.gz"
      sha256 "3ae668d032d59c8866377cd337132736c277afe15016cfc1a120e382180cd208"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imbivek08/dockwatch/releases/download/v0.1.0/dockwatch_0.1.0_linux_arm64.tar.gz"
      sha256 "4dfc28383b9a3cdbfc27c842207c74565fd81df03e26eb95fcbb671dbeb5779a"
    end

    on_intel do
      url "https://github.com/imbivek08/dockwatch/releases/download/v0.1.0/dockwatch_0.1.0_linux_amd64.tar.gz"
      sha256 "00eb8e7e0308a1944e59baab6ba63b55b8f56ceef8de54b7ea958f51a235bdce"
    end
  end

  def install
    bin.install "dockwatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dockwatch -version")
  end
end
