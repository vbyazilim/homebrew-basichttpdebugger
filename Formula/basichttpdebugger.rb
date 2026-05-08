class Basichttpdebugger < Formula
  desc "Basic https server for debug incoming http requests"
  homepage "https://github.com/vbyazilim/basichttpdebugger"
  url "https://github.com/vbyazilim/basichttpdebugger/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "0d71e041e9fa36c0d7d7274bcd7a582dabca57607f00c3e84471d2afbc6723ba"
  license "MIT"

  bottle do
    root_url "https://github.com/vbyazilim/homebrew-basichttpdebugger/releases/download/basichttpdebugger-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "7d1fa1c49b2fb04527498dbdce0ac3d0996290c2c468a4bc7d73040ada6bdec8"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "09127ea6425ba12f5bf556cf287f8426efaf7be9fb24ccc39187013e7bfd03df"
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
