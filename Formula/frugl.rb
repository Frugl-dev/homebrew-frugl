class Frugl < Formula
  desc "Upload anonymized AI-coding session logs to hosted Frugl"
  homepage "https://github.com/Frugl-dev/Frugl-cli"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/Frugl-dev/Frugl-cli/releases/download/v0.2.1/frugl-v0.2.1-0baea0a-darwin-arm64.tar.gz"
      sha256 "c0368d8915521324aa3a40a2453129e0ad4f2e113e72ca7c07bd2ca0515ad47c"
    end
    on_intel do
      url "https://github.com/Frugl-dev/Frugl-cli/releases/download/v0.2.1/frugl-v0.2.1-0baea0a-darwin-x64.tar.gz"
      sha256 "5a5510a42b6dfc248c8b900f31887e64d40c73cb8a35ac6b8fb0d2a22e71d86f"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/frugl"
  end

  test do
    assert_match "frugl/#{version}", shell_output("#{bin}/frugl --version")
  end
end
