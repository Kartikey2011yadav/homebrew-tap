class Fpm < Formula
  desc "Fast Package Manager for Python"
  homepage "https://github.com/Kartikey2011yadav/fpm"
  license "MIT"
  version "0.3.0"

  on_macos do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.3.0/fpm-0.3.0-darwin-amd64.tar.gz"
      sha256 "182eeddb1d91abb7f03984522be934ecf1014c337689883d1ff03b57421b0267"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.3.0/fpm-0.3.0-darwin-arm64.tar.gz"
      sha256 "7bd140b3814ac3bced1e82074d365f9dded50c8cae5acf6e0a8419ff70112a07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.3.0/fpm-0.3.0-linux-amd64.tar.gz"
      sha256 "da4ad8920fb3cdd169d7298726f5aab6ef8b77a4846dc9f23d83ce6d5104ee73"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.3.0/fpm-0.3.0-linux-arm64.tar.gz"
      sha256 "3c965955d824019761e43dd79bba2c81cd193fd1e9034bd74763e1a014c6881b"
    end
  end

  def install
    bin.install "fpm"
  end

  test do
    assert_match "fpm", shell_output("#{bin}/fpm --version")
  end
end
