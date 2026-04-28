class EdiJson < Formula
  desc "Local-first EDI-to-JSON translator for X12 and UN/EDIFACT"
  homepage "https://github.com/johnmonarch/EDIForge"
  url "https://github.com/johnmonarch/EDIForge/archive/refs/tags/v0.1.0-alpha.3.tar.gz"
  sha256 "d5efb3ca54456aa4059d23ed7d09b13e3908769d492fd40b931a259230a5f65c"
  license "Apache-2.0"
  head "https://github.com/johnmonarch/EDIForge.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/johnmonarch/ediforge/internal/app.Version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/edi-json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edi-json version")
  end
end
