# Bump formula overwrites Formula/dib.rb; edit .github/templates/dib.rb instead.
class Dib < Formula
  desc "Menu bar app that switches the input microphone for each app"
  homepage "https://github.com/22mb/dib"
  url "https://github.com/22mb/dib/releases/download/v0.1.0/dib-macos-arm64.tar.gz"
  sha256 "be70fd4fbdd565ea936ada69bff864411e1332f6e3454b76cf48bc63a6f879ba"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    prefix.install "dib.app"
    bin.install_symlink prefix/"dib.app/Contents/Resources/dib"
  end

  service do
    run opt_prefix/"dib.app/Contents/MacOS/dib"
    keep_alive successful_exit: false
    process_type :interactive
    error_log_path var/"log/dib.log"
  end

  test do
    assert_equal "dib #{version}", shell_output("#{bin}/dib --version").strip
  end
end
