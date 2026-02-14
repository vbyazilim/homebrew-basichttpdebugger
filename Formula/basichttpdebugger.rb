class Basichttpdebugger < Formula
  desc "Basic https server for debug incoming http requests"
  homepage "https://github.com/vbyazilim/basichttpdebugger"
  url "https://github.com/vbyazilim/basichttpdebugger/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "a39550562ed2f4d0d3a0d85e5a7f9924622e4ba5fcfa60dda6846681ae4d18c4"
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
