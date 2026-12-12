class Revu < Formula
  desc "Review a branch an agent wrote and tell the agent what confused you"
  homepage "https://github.com/masonkmeyer/revu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masonkmeyer/revu/releases/download/v0.1.6/revu-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "fb8880de56f40e8fbfe9a7c415d50e197650643d046dd1c37e11ee12816f2825"
    end
    on_intel do
      url "https://github.com/masonkmeyer/revu/releases/download/v0.1.6/revu-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "1fb760517689eb18a578a592794e43577cc488931e6f3041cba09c24e34909bb"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revu --version")
  end
end
