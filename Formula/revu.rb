class Revu < Formula
  desc "Review a branch an agent wrote and tell the agent what confused you"
  homepage "https://github.com/masonkmeyer/revu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masonkmeyer/revu/releases/download/v0.1.5/revu-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "e336d1d95cf3a20e3198ac8e97eb9dee5da34521ec0788cabb409c0db9f39ec3"
    end
    on_intel do
      url "https://github.com/masonkmeyer/revu/releases/download/v0.1.5/revu-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "8d1119a0b1c851a9217661f5c7f77603c6691d97fad9288e531a865e5be722df"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revu --version")
  end
end
