# typed: false
# frozen_string_literal: true

class Chilly < Formula
  desc "Search chill.institute and send transfers from the terminal"
  homepage "https://chill.institute"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.3/chilly_2.8.3_darwin_amd64.tar.gz"
      sha256 "86f4583d55759930d13f0935109f83209f91ca348828f7a50e7cc3e418cd9fae"
    end
    on_arm do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.3/chilly_2.8.3_darwin_arm64.tar.gz"
      sha256 "37f5a64588f8c1fa87258c06b1e4ad68fad79a92df1718aa0e709285be184738"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.3/chilly_2.8.3_linux_amd64.tar.gz"
      sha256 "fa4fb32c27a1381733ce9be57d351180430f2b98d6ccaad7d57f4b00890708ac"
    end
    on_arm do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.3/chilly_2.8.3_linux_arm64.tar.gz"
      sha256 "6621cfc59d6e590e6a238d68016751a4ffff35c62a87c38f7e2f6aea97353174"
    end
  end

  def install
    bin.install "chilly"
  end

  test do
    system bin/"chilly", "version", "--output", "json"
  end
end
