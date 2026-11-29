class Fpm < Formula
  desc "Fast Package Manager for Python"
  homepage "https://github.com/Kartikey2011yadav/fpm"
  license "MIT"
  version "0.4.2"

  on_macos do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.2/fpm-0.4.2-darwin-amd64.tar.gz"
      sha256 "4c50ad6c5e9f545d22e180da80ba82bdcba8c5ccd8ffff7c178a2c0c07bdd626"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.2/fpm-0.4.2-darwin-arm64.tar.gz"
      sha256 "f0a0b86da0904be8ab2ab071e5230d504952b0809e8d9507780f521e22afd205"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.2/fpm-0.4.2-linux-amd64.tar.gz"
      sha256 "e8bee1ce5b7811531f555655f2e5edfbe57e35c9e1c64aa5b5ea1fc9a7e6d100"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.4.2/fpm-0.4.2-linux-arm64.tar.gz"
      sha256 "8dff0844bb410243e4560233a1bf84d32a77a673d1375d9dfff2a3d737c971af"
    end
  end

  def install
    bin.install "fpm"
  end

  test do
    assert_match "fpm", shell_output("#{bin}/fpm --version")
  end
end
