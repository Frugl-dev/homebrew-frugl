class Frugl < Formula
  desc "Upload anonymized AI-coding session logs to hosted Frugl"
  homepage "https://github.com/Frugl-dev/Frugl-cli"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/Frugl-dev/Frugl-cli/releases/download/v0.2.1/frugl-v0.2.1-72a13aa-darwin-arm64.tar.gz"
      sha256 "2f459c1538d77ddd6e5ffe0b4d5a05d135d3089c1d6155b9f5a909125ef47a65"
    end
    on_intel do
      url "https://github.com/Frugl-dev/Frugl-cli/releases/download/v0.2.1/frugl-v0.2.1-72a13aa-darwin-x64.tar.gz"
      sha256 "e7f14bb414193d73e97f73ae1a405bbae86cb8650acb9022d00fcc31192017cb"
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
