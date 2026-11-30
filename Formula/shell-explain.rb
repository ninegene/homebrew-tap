class ShellExplain < Formula
  desc "Offline reference for shell commands: examples, options and mistakes"
  homepage "https://shell-explain.ninegene.com"
  url "https://github.com/ninegene/shell-explain/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "381f0bff901273b7b4987021b17511594e8be66b321681449328e20e93cc79e6"
  revision 1
  license "MIT"
  head "https://github.com/ninegene/shell-explain.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"explain"), "./cmd/explain"
    prefix.install "third-party"
    (prefix/"docs").install "docs/third-party-notices.md"
    go_version = Utils.safe_popen_read("go", "env", "GOVERSION").strip
    (prefix/"HOMEBREW-BUILD.txt").write "Homebrew built this binary with #{go_version}. " \
                                      "The included third-party inventory records the upstream release toolchain.\n"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/explain --version")
    assert_match "grep", shell_output("#{bin}/explain grep")
    assert_predicate prefix/"third-party/go-runtime/LICENSE", :file?
    assert_predicate prefix/"third-party/go-yaml/NOTICE", :file?
    assert_predicate prefix/"docs/third-party-notices.md", :file?
    assert_match "go1.", (prefix/"HOMEBREW-BUILD.txt").read
  end
end
