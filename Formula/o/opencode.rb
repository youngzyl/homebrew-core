class Opencode < Formula
  desc "AI coding agent, built for the terminal"
  homepage "https://opencode.ai"
  url "https://registry.npmjs.org/opencode-ai/-/opencode-ai-1.14.28.tgz"
  sha256 "44095353a5f8576a20db2b29d885a80512723169b3de43f671371afd715afeae"
  license "MIT"

  livecheck do
    throttle 10, days: 1
  end

  on_macos do
    on_arm do
      resource "opencode-darwin-arm64" do
        url "https://registry.npmjs.org/opencode-darwin-arm64/-/opencode-darwin-arm64-1.14.28.tgz"
        sha256 "90af90a4654547c85bf8707eb1dfebb0094b4f022d7dce147185bc05678569db"
      end
    end

    on_intel do
      resource "opencode-darwin-x64" do
        url "https://registry.npmjs.org/opencode-darwin-x64/-/opencode-darwin-x64-1.14.28.tgz"
        sha256 "a045ea4023465a0bc927d10f267abdcc8fce3f51690ded1538af2e6cc8d3a429"
      end
    end
  end

  on_linux do
    on_arm do
      resource "opencode-linux-arm64" do
        url "https://registry.npmjs.org/opencode-linux-arm64/-/opencode-linux-arm64-1.14.28.tgz"
        sha256 "4781bd69306fcbbf1182cdd49a79612df73c245a53beb59e6cd5106c15fb97e6"
      end
    end

    on_intel do
      resource "opencode-linux-x64" do
        url "https://registry.npmjs.org/opencode-linux-x64/-/opencode-linux-x64-1.14.28.tgz"
        sha256 "1baa3ce7d1c7da54576cbd53811cbc698b103e53a45f48a4c483c828f326092c"
      end
    end
  end

  depends_on "node"
  depends_on "ripgrep"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    os = OS.linux? ? "linux" : "darwin"

    # Stage the platform-specific native binary directly, creating the
    # bin/.opencode file that the JS wrapper checks before falling back to
    # node_modules traversal (which fails in Homebrew's build environment).
    resource("opencode-#{os}-#{arch}").stage do
      (libexec/"lib/node_modules/opencode-ai/bin").install "bin/opencode" => ".opencode"
    end

    node_modules = libexec/"lib/node_modules/opencode-ai/node_modules"
    node_modules.children.each do |d|
      next unless d.directory?

      rm_r d if d.basename.to_s.start_with?("opencode-")
    end if node_modules.exist?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode --version")
    assert_match "opencode", shell_output("#{bin}/opencode models")
  end
end
