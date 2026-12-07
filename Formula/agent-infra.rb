class AgentInfra < Formula
  desc "Bootstrap tool for AI multi-tool collaboration infrastructure"
  homepage "https://github.com/fitlab-ai/agent-infra"
  url "https://registry.npmjs.org/@fitlab-ai/agent-infra/-/agent-infra-0.12.8.tgz"
  sha256 "ce9a62e2232f0dc0a935afd3810a11140913a46f6bf4f4a313cc21d5245647a9"
  license "MIT"
  bottle do
    root_url "https://github.com/fitlab-ai/agent-infra/releases/download/v0.12.8"
    sha256 cellar: :any, arm64_golden_gate: "21400dd5ca47a2aa5ac625d0591ffe015bbfe09d14dc8094d1ae2e69c4a7e573"
    sha256 cellar: :any, arm64_tahoe:       "6d2332b520717201b2bc4eba11b8623019cec3d1cd861d997cfab5a2d542d762"
    sha256 cellar: :any, arm64_sequoia:     "0a8b22962da1e7759f2c0e4c79fc11b01781df49fd71ee048dcf587dff57bdb2"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-infra version")
  end
end
