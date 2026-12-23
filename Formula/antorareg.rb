class Antorareg < Formula
  desc "Antora registry management CLI"
  homepage "https://github.com/antora-supplemental/antorareg"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antora-supplemental/antorareg/releases/download/v0.1.1/antorareg-macos-arm64"
      sha256 "c5460ee566f864189b9f0ffc4b826c7054b3f21f748753ff64b7e61248145705"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/antora-supplemental/antorareg/releases/download/v0.1.1/antorareg-linux-arm64"
      sha256 "e291f7668146facdcaa97a226334ea4dc602b49299d8ba137cfec83a28cc421a"
    end
    on_intel do
      url "https://github.com/antora-supplemental/antorareg/releases/download/v0.1.1/antorareg-linux-x64"
      sha256 "abb7a6345e57610578dfd6f123fcaf505d6e451cf2d32fd9658337535f63e41a"
    end
  end

  def install
    target = Dir["antorareg-*"].first
    bin.install target => "antorareg"
  end
end
