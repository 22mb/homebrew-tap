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
      url "https://github.com/22mb/kura/releases/download/v0.2.0/kura-macos-arm64"
      sha256 "b8961c46b6169d7981d8b98384dd82761fece3f3815bee5410032184581e63a2"
    end
    on_intel do
      url "https://github.com/22mb/kura/releases/download/v0.2.0/kura-macos-x64"
      sha256 "9ac82ddfa23694b601934a9226e046f9dbb7557a8b45e1aaf254036073c6e2d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/22mb/kura/releases/download/v0.2.0/kura-linux-arm64"
      sha256 "4bf9d4f2270a6a22b6d8636f7ad7fcb0c5ff1d2bfb4421b096d1bcd1d2b87bb8"
    end
    on_intel do
      url "https://github.com/22mb/kura/releases/download/v0.2.0/kura-linux-x64"
      sha256 "3f6965e693e9f866c1b9e188258b93a2527aa95c0c1755c9204506a1a0873be0"
    end
  end

  def install
    bin.install Dir["kura-*"].first => "kura"
  end

  test do
    assert_equal "kura #{version}", shell_output("#{bin}/kura --version").strip
  end
end
