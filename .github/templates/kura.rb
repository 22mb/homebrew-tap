# Edit .github/templates/kura.rb rather than Formula/kura.rb, because the Bump
# formula workflow overwrites Formula/kura.rb from the template whenever it runs.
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
      url "https://github.com/22mb/kura/releases/download/{{TAG}}/kura-macos-arm64"
      sha256 "{{SHA256_KURA_MACOS_ARM64}}"
    end
    on_intel do
      url "https://github.com/22mb/kura/releases/download/{{TAG}}/kura-macos-x64"
      sha256 "{{SHA256_KURA_MACOS_X64}}"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/22mb/kura/releases/download/{{TAG}}/kura-linux-arm64"
      sha256 "{{SHA256_KURA_LINUX_ARM64}}"
    end
    on_intel do
      url "https://github.com/22mb/kura/releases/download/{{TAG}}/kura-linux-x64"
      sha256 "{{SHA256_KURA_LINUX_X64}}"
    end
  end

  def install
    bin.install Dir["kura-*"].first => "kura"
  end

  test do
    assert_equal "kura #{version}", shell_output("#{bin}/kura --version").strip
  end
end
