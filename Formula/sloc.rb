class Sloc < Formula
  desc "Count code, comment and blank lines across 78 languages"
  homepage "https://github.com/coldhighsun/Sloc"
  version "4.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/coldhighsun/Sloc/releases/download/v#{version}/sloc-#{version}-osx-arm64.zip"
      sha256 "65320a7de0d204187af363ad94a630288dc768075b1ae2f08d78465f61775d5e"
    end
    on_intel do
      url "https://github.com/coldhighsun/Sloc/releases/download/v#{version}/sloc-#{version}-osx-x64.zip"
      sha256 "f921cb1063b1cec1ab8f53657a3138537a8f8ebe4cea069b9990a2837e2d5b5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coldhighsun/Sloc/releases/download/v#{version}/sloc-#{version}-linux-arm64.zip"
      sha256 "b08e5febeea39a9f7d3688f3bdaf531e970c353df4a399d7aef3753b8c680780"
    end
    on_intel do
      url "https://github.com/coldhighsun/Sloc/releases/download/v#{version}/sloc-#{version}-linux-x64.zip"
      sha256 "18385406756f30c720174067e75d5ad112f9046128ad1b78ee0ffdb2f7b0575c"
    end
  end

  def install
    bin.install "sloc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sloc --version")
  end
end
