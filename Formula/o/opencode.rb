     1|class Opencode < Formula
     2|  desc "AI coding agent, built for the terminal"
     3|  homepage "https://opencode.ai"
     4|  url "https://registry.npmjs.org/opencode-ai/-/opencode-ai-1.14.29.tgz"
     5|  sha256 "94dfea34b2fd83856ff0d7d3030bcbd8a4475deb3bc93263b398b973f96a1939"
     6|  license "MIT"
     7|
     8|  livecheck do
     9|    throttle 10, days: 1
    10|  end
    11|
    12|  depends_on "node"
    13|  depends_on "ripgrep"
    14|
    15|  resource "binary" do
    16|    on_macos do
    17|      on_arm do
    18|        url "https://registry.npmjs.org/opencode-darwin-arm64/-/opencode-darwin-arm64-1.14.29.tgz"
    19|        sha256 "7373549a269aba6ab9aed0f1d841932fb0832c4c2ea37379561137d8874aa668"
    20|      end
    21|      on_intel do
    22|        url "https://registry.npmjs.org/opencode-darwin-x64/-/opencode-darwin-x64-1.14.29.tgz"
    23|        sha256 "673e93a963648b3925c10d9588a5698322453db66d06c7ab931e39303b146903"
    24|      end
    25|    end
    26|    on_linux do
    27|      on_arm do
    28|        url "https://registry.npmjs.org/opencode-linux-arm64/-/opencode-linux-arm64-1.14.29.tgz"
    29|        sha256 "38d0be95d181634bb2d1b8b58a23e3dec979acfaf40c285cbb2c8cec189567b6"
    30|      end
    31|      on_intel do
    32|        url "https://registry.npmjs.org/opencode-linux-x64/-/opencode-linux-x64-1.14.29.tgz"
    33|        sha256 "621f64a4f6f9d96e756eb228d5cc5260b42b3781ed1580979a172312b5ebbc71"
    34|      end
    35|    end
    36|  end
    37|
    38|  def install
    39|    system "npm", "install", *std_npm_args
    40|    bin.install_symlink libexec.glob("bin/*")
    41|
    42|    resource("binary").stage do
    43|      target = libexec/"lib/node_modules/opencode-ai/bin/.opencode"
    44|      FileUtils.cp "package/bin/opencode", target
    45|      target.chmod 0755
    46|    end
    47|  end
    48|
    49|  test do
    50|    assert_match version.to_s, shell_output("#{bin}/opencode --version")
    51|    assert_match "opencode", shell_output("#{bin}/opencode models")
    52|  end
    53|end
    54|