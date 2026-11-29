class ShellExplain < Formula
  desc "Offline reference for shell commands: examples, options and mistakes"
  homepage "https://shell-explain.ninegene.com"
  url "https://github.com/ninegene/shell-explain/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "6a5b29f0b3ebd78103803cfa19d99292a750a40ff8cc4158a322175c33572c06"
  license "MIT"
  head "https://github.com/ninegene/shell-explain.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"explain"), "./cmd/explain"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/explain --version")
    assert_match "grep", shell_output("#{bin}/explain grep")
  end
end
