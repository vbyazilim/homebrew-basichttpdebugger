class Basichttpdebugger < Formula
  desc "Basic https server for debug incoming http requests"
  homepage "https://github.com/vbyazilim/basichttpdebugger"
  url "https://github.com/vbyazilim/basichttpdebugger/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "0d71e041e9fa36c0d7d7274bcd7a582dabca57607f00c3e84471d2afbc6723ba"
  license "MIT"

  bottle do
    root_url "https://github.com/vbyazilim/homebrew-basichttpdebugger/releases/download/basichttpdebugger-0.6.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ff8ec501a6d8771d8421ea0920e1751b8699c40034ad18bf3cf534a3e6231735"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "465744160e92639ca58f43c1c974222a40baec6f57ecbfd40c855ec25ecae59a"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    output = shell_output("#{bin}/basichttpdebugger -version 2>&1")
    assert_match version.to_s, output
  end
end
