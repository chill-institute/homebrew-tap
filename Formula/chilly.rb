# typed: false
# frozen_string_literal: true

class Chilly < Formula
  desc "Search chill.institute and send transfers from the terminal"
  homepage "https://chill.institute"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.4/chilly_2.8.4_darwin_amd64.tar.gz"
      sha256 "4ac5fe93a7516e264ade3b80eff4c9962d19228a49f6f4798f50ea9080080fc1"
    end
    on_arm do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.4/chilly_2.8.4_darwin_arm64.tar.gz"
      sha256 "d551f10ed746e80643e5ac7e1c8c4933851165d191160897f1fa5d20a49d1001"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.4/chilly_2.8.4_linux_amd64.tar.gz"
      sha256 "c275287d13084b198db77a8ac3160dafff4edcf50bdc331515a2c55ed5b629e0"
    end
    on_arm do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.4/chilly_2.8.4_linux_arm64.tar.gz"
      sha256 "a807d382244e52a9b0e1f6c051975b948db8dc43c43bece6ecd4a19416da87fd"
    end
  end

  def install
    bin.install "chilly"
  end

  test do
    system bin/"chilly", "version", "--output", "json"
  end
end
