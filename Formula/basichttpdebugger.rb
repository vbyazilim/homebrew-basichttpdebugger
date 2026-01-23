class Basichttpdebugger < Formula
  desc "Basic https server for debug incoming http requests"
  homepage "https://github.com/vbyazilim/basichttpdebugger"
  url "https://github.com/vbyazilim/basichttpdebugger/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "66641873c4ae5b7ebb4468460e5fdabfa25ff81a4624305a481a80078563668d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    output = shell_output("#{bin}/basichttpdebugger -version 2>&1")
    assert_match version.to_s, output
  end
end
