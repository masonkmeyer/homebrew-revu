# Template for the Homebrew tap formula. CI fills in the @PLACEHOLDERS@ on every
# release and commits the result to the homebrew-revu tap as Formula/revu.rb.
class Revu < Formula
  desc "Review a branch, especially one an agent wrote, and tell the agent what confused you"
  homepage "https://github.com/masonkmeyer/revu"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masonkmeyer/revu/releases/download/v0.1.0/revu-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5408913581b249c3952d161d263c9d1e65a8ad076baadc32a17ff6de1dc6ea29"
    end
    on_intel do
      url "https://github.com/masonkmeyer/revu/releases/download/v0.1.0/revu-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9bc2005d4964993fdc1b0ead1b368e6ae004cc5d26ba4db0fa1deb618187ca8d"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revu --version")
  end
end
