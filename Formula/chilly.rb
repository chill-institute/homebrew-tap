# typed: false
# frozen_string_literal: true

class Chilly < Formula
  desc "Search chill.institute and send transfers from the terminal"
  homepage "https://chill.institute"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.2/chilly_2.8.2_darwin_amd64.tar.gz"
      sha256 "36dc88db73ced786a01007780da587ee7f4ea9490859e7895ea96f559cfdecf4"
    end
    on_arm do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.2/chilly_2.8.2_darwin_arm64.tar.gz"
      sha256 "c602ff60867685b7977ddebdcb98c24e907a1e15251177833c8181d8a3d50377"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.2/chilly_2.8.2_linux_amd64.tar.gz"
      sha256 "40d4b5d28b96aefd8a85ab33625939cac0af73739c8a9009eb2a8a682c9b78d0"
    end
    on_arm do
      url "https://github.com/chill-institute/chill-cli/releases/download/v2.8.2/chilly_2.8.2_linux_arm64.tar.gz"
      sha256 "14d9f3d1bb924e68834aac58efecaa9ba2ea2757042868d17f8a25c48ca598f2"
    end
  end

  def install
    bin.install "chilly"
  end

  test do
    system bin/"chilly", "version", "--output", "json"
  end
end
