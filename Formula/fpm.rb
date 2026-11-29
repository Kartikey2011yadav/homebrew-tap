class Fpm < Formula
  desc "Fast Package Manager for Python"
  homepage "https://github.com/Kartikey2011yadav/fpm"
  license "MIT"
  version "0.4.1"

  on_macos do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.1/fpm-0.4.1-darwin-amd64.tar.gz"
      sha256 "29236924dc0de4f9195f6f880ce95f7a4a444bad981f295d149ca12c03ed1478"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.1/fpm-0.4.1-darwin-arm64.tar.gz"
      sha256 "1e72bbeec4929cba012b2e3441f22fe6fc1c5ff5d80ea2a44d9a3b55f5c25000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.1/fpm-0.4.1-linux-amd64.tar.gz"
      sha256 "61b4a9d3a3a7681134dcebaec0edb64d2fde3a262a673682c7cae8d26bce85ac"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.1/fpm-0.4.1-linux-arm64.tar.gz"
      sha256 "bd18a8a7ec051ae3df212c5e349e26871e4b2f6417a10420b5effd50c3481760"
    end
  end

  def install
    bin.install "fpm"
  end

  test do
    assert_match "fpm", shell_output("#{bin}/fpm --version")
  end
end
