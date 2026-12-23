class AntoraSourceResolver < Formula
  desc "Resolve Antora content sources locally and across org repositories"
  homepage "https://github.com/antora-supplemental/antora-source-resolver"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/antora-supplemental/antora-source-resolver/releases/download/v0.1.3/antora-source-resolver-macos-arm64.tar.gz"
      sha256 "09a3171367cda0e42fd08d2919f4d5368d37e4a09620530c05949a9f237afefd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/antora-supplemental/antora-source-resolver/releases/download/v0.1.3/antora-source-resolver-linux-x64.tar.gz"
      sha256 "59fa84e3dbae4a245bac9753b3226b70b9db2b127eefacd13a4f8aea1db183de"
    end
  end

  def install
    bin.install "antora-source-resolver" if File.exist?("antora-source-resolver")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
