class Fpm < Formula
  desc "Fast Package Manager for Python"
  homepage "https://github.com/Kartikey2011yadav/fpm"
  license "MIT"
  version "0.2.1"

  on_macos do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.2.1/fpm-0.2.1-darwin-amd64.tar.gz"
      sha256 "3eaf368a7a7c568d51d54af69ff6d7bde59af9e832c984450260ff10cd3ab2e7"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.2.1/fpm-0.2.1-darwin-arm64.tar.gz"
      sha256 "2234b94ce1a4ee8ab05971285df5813970528a7a3cfbb4e281256350beaade8a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.2.1/fpm-0.2.1-linux-amd64.tar.gz"
      sha256 "b186400b837acf16be5665f933cb5b4535c4530e88d9aade5b08b743391f0d36"
    end
    on_arm do
      url "https://github.com/Kartikey2011yadav/fpm/releases/download/v0.2.1/fpm-0.2.1-linux-arm64.tar.gz"
      sha256 "1295fd1b93ae617bc35a8464c0fb6b55b076f51d5177f5cd422b82b4009fce5a"
    end
  end

  def install
    bin.install "fpm"
  end

  test do
    assert_match "fpm", shell_output("#{bin}/fpm --version")
  end
end
