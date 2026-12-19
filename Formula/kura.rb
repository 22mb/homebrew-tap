# Bump formula overwrites Formula/kura.rb; edit .github/templates/kura.rb instead.
class Kura < Formula
  desc "Organize local Git repositories by host and pick one with fuzzy search"
  homepage "https://github.com/22mb/kura"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/22mb/kura/releases/download/v0.1.0/kura-macos-arm64"
      sha256 "7d707db0e51fc7e0ac7b97c5f526017b546801cc6f80e71d2a8f26bf721bbdf5"
    end
    on_intel do
      url "https://github.com/22mb/kura/releases/download/v0.1.0/kura-macos-x64"
      sha256 "88d0a3e7cca1ff217f8804f82120c8c963c29b13da050c3ac0394fa023cce94c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/22mb/kura/releases/download/v0.1.0/kura-linux-arm64"
      sha256 "65087832985bb549448b828a812e2fdfec5c8b9927916266008577a696a99133"
    end
    on_intel do
      url "https://github.com/22mb/kura/releases/download/v0.1.0/kura-linux-x64"
      sha256 "79aaa2e60a42fd689a80aa55a6b882518cbd4c87e5736ae66763cd51d505eee6"
    end
  end

  def install
    bin.install Dir["kura-*"].first => "kura"
  end

  test do
    assert_equal "kura #{version}", shell_output("#{bin}/kura --version").strip
  end
end
